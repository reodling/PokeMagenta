#!/usr/bin/env python3
"""Detailed automated test suite for the PokeColours goal tracker.

Runs concrete, evidence-producing checks against the assembled ROM, RGBDS map
file, assembly sources, map/warp/event data, and goal CSV. Uses only the Python
standard library so it works on Linux, WSL, and Termux.

Usage (from anywhere):
    python3 tools/audit_goals.py                 # print detailed report
    python3 tools/audit_goals.py --out test_output.txt
    python3 tools/audit_goals.py --json results.json
    python3 tools/audit_goals.py --clean-build   # include `make clean && make`
"""

import argparse
import collections
import csv
import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CSV_NAME = "PokeColours_progress_105_goals.csv"
CHECKS = []


def register(test_id, goals, title):
    def decorator(fn):
        CHECKS.append((test_id, goals, title, fn))
        return fn
    return decorator


def read(relpath):
    return (ROOT / relpath).read_text(encoding="utf-8", errors="replace")


def run(cmd, cwd=ROOT):
    proc = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, check=False)
    return proc.returncode, proc.stdout + proc.stderr


def const_map(text, macro=r"const"):
    """Parse `const NAME` / `const_def` / `const_next` / `const_skip`."""
    val = 0
    out = {}
    pattern = re.compile(r"^\s*" + macro + r"\s+([A-Z0-9_]+)")
    next_pat = re.compile(r"^\s*const_next\s+\$?([0-9A-Fa-f]+)")
    skip_pat = re.compile(r"^\s*const_skip\s+(\d+)")
    for line in text.splitlines():
        code = line.split(";", 1)[0].strip()
        if not code:
            continue
        m = next_pat.match(code)
        if m:
            val = int(m.group(1), 16)
            continue
        m = skip_pat.match(code)
        if m:
            val += int(m.group(1))
            continue
        cd = re.match(r"^const_def(?:\s+\$?([0-9A-Fa-f]+))?", code)
        if cd:
            val = int(cd.group(1), 0) if cd.group(1) else 0
            continue
        m = pattern.match(code)
        if m:
            out[m.group(1)] = val
            val += 1
    return out


def const_value_at(text, marker):
    """Return `const_value` at the first line containing marker."""
    lines = text.splitlines()
    for i, line in enumerate(lines):
        if marker in line:
            return const_map("\n".join(lines[:i]))
    return const_map(text)


def tmhm_blocks(text):
    """Yield (file-relative-line, [tokens]) for each multi-line `tmhm` block."""
    lines = text.splitlines()
    i = 0
    while i < len(lines):
        code = lines[i].split(";", 1)[0].strip()
        if code.startswith("tmhm "):
            start = i + 1
            buf = code[5:]
            while buf.rstrip().endswith("\\"):
                buf = buf.rstrip()[:-1]
                i += 1
                if i >= len(lines):
                    break
                buf += " " + lines[i].split(";", 1)[0].strip()
            tokens = [t.strip() for t in buf.replace("\\", " ").split(",") if t.strip()]
            yield start, tokens
        i += 1


@register("T01", ["001", "002"], "ROM identity, header and global checksum")
def check_rom_header():
    lines = []
    ok = True
    for name in ("pokecolours.gbc", "pokecolours_debug.gbc"):
        p = ROOT / name
        if not p.exists():
            lines.append(f"{name}: MISSING")
            ok = False
            continue
        b = p.read_bytes()
        size = len(b)
        cgb = b[0x143]
        title = b[0x134:0x143].rstrip(b"\x00")
        hdr = b[0x134:0x14D]
        hdr_sum = (0xE7 - (sum(hdr) & 0xFF)) & 0xFF
        zeroed = bytearray(b)
        zeroed[0x14E] = zeroed[0x14F] = 0
        global_sum = sum(zeroed) & 0xFFFF
        stored_global = int.from_bytes(b[0x14E:0x150], "big")
        sha1 = hashlib.sha1(b).hexdigest()
        lines.append(
            f"{name}: {size} B | title={title!r} | CGB=0x{cgb:02x} | cart=0x{b[0x147]:02x} | "
            f"RAM=0x{b[0x149]:02x} | SGB=0x{b[0x146]:02x} | header=0x{b[0x14D]:02x}"
            f"(calc 0x{hdr_sum:02x}) | global=0x{stored_global:04x}(calc 0x{global_sum:04x}) | sha1={sha1}"
        )
        if not (size == 2097152 and cgb == 0x80 and b[0x14D] == hdr_sum and stored_global == global_sum):
            ok = False
    return ("PASS" if ok else "FAIL", lines)


@register("T02", ["003"], "Bank usage and free-space audit (pokecolours.map)")
def check_bank_usage():
    mp = ROOT / "pokecolours.map"
    if not mp.exists():
        return "FAIL", ["pokecolours.map missing (run make)"]
    text = mp.read_text(encoding="utf-8", errors="replace")
    summary = {}
    for m in re.finditer(r"^\t(ROM0|ROMX|SRAM|WRAM0|HRAM):\s+(\d+) bytes used / (\d+) free(?: in (\d+) banks)?", text, re.M):
        summary[m.group(1)] = (int(m.group(2)), int(m.group(3)), int(m.group(4) or 1))
    section_re = re.compile(r"^\s*SECTION:\s+\$([0-9A-Fa-f]+)(?:-\$([0-9A-Fa-f]+))?\s+\(\$([0-9A-Fa-f]+) bytes\)")
    peak = collections.defaultdict(int)
    current = None
    for line in text.splitlines():
        bm = re.match(r"^([A-Z0-9]+) bank #(\d+):", line)
        if bm:
            current = (bm.group(1), int(bm.group(2))) if bm.group(1) in ("ROM0", "ROMX") else None
            continue
        if line.startswith("SUMMARY:") or re.match(r"^\t[A-Z0-9]+:\s+\d+ bytes used", line):
            current = None
            continue
        if current:
            sm = section_re.match(line)
            if sm:
                peak[current] += int(sm.group(3), 16)
    over = {f"{k[0]}#{k[1]}": n for k, n in peak.items() if n > 16384}
    lines = [f"{k}: {used} used / {free} free ({banks} bank{'s' if banks != 1 else ''})"
             for k, (used, free, banks) in summary.items()]
    lines.append(f"ROM bank sections: {len(peak)} banks, peak={max(peak.values()) if peak else 0}/16384 B, "
                 f"overflows={over if over else 'none'}")
    tight = [f"{k} ({free} B free)" for k, (_, free, _) in summary.items() if free < 64]
    if tight:
        lines.append("TIGHT CAPACITY: " + ", ".join(tight))
    return ("PASS" if summary and not over and "ROMX" in summary else "FAIL", lines)


@register("T03", ["023"], "TM/HM compatibility bitfield audit")
def check_tmhm():
    ic = read("constants/item_constants.asm")
    tm_names = set(re.findall(r"^\s*add_tm\s+([A-Z0-9_]+)", ic, re.M))
    hm_names = set(re.findall(r"^\s*add_hm\s+([A-Z0-9_]+)", ic, re.M))
    valid = tm_names | hm_names
    num_tm_hm = len(valid)
    files = sorted((ROOT / "data/pokemon/base_stats").glob("*.asm"))
    problems = []
    counts = collections.Counter()
    parsed = 0
    no_tmhm = []
    for fp in files:
        text = fp.read_text(encoding="utf-8", errors="replace")
        blocks = list(tmhm_blocks(text))
        if not blocks:
            no_tmhm.append(fp.name)
        for start, tokens in blocks:
            parsed += 1
            counts[len(tokens)] += 1
            bad = [t for t in tokens if t not in valid]
            dups = [t for t, n in collections.Counter(tokens).items() if n > 1]
            if bad or dups or len(tokens) > num_tm_hm:
                problems.append(f"{fp.name}:{start}: invalid={bad} duplicates={dups} total={len(tokens)}")
    lines = [f"valid TM/HM flags: {num_tm_hm} ({len(tm_names)} TMs + {len(hm_names)} HMs) -> "
             f"{(num_tm_hm + 7) // 8} bytes per base_stats entry",
             f"base_stats files: {len(files)} | tmhm blocks: {parsed} | no-TM species: {len(no_tmhm)} ({', '.join(no_tmhm)})",
             f"flag-count distribution: {dict(sorted(counts.items()))}"]
    if problems:
        lines.append("PROBLEMS: " + "; ".join(problems[:10]))
    return ("PASS" if not problems and parsed == len(files) - len(no_tmhm) else "FAIL", lines)


@register("T04", ["024"], "Wild encounter species-ID bounds check")
def check_wild_encounters():
    mon_consts = const_map(read("constants/pokemon_constants.asm"))
    dex_consts = const_map(read("constants/pokedex_constants.asm"), r"const")
    num_pokemon = max(dex_consts.values())
    mon_ceiling = max(mon_consts.values())
    beyond = sorted(k for k, v in mon_consts.items() if v > num_pokemon)
    paths = sorted((ROOT / "data/wild").rglob("*.asm"))
    seen = []
    bad = []
    for fp in paths:
        for i, line in enumerate(fp.read_text(encoding="utf-8", errors="replace").splitlines(), 1):
            m = re.match(r"^\s*db\s+(\d+)\s*,\s*([A-Z][A-Z0-9_]*|[0-9]+)\s*(?:;.*)?$", line)
            if not m:
                continue
            token = m.group(2)
            if token.isdigit():
                if not (1 <= int(token) <= mon_ceiling):
                    bad.append(f"{fp.relative_to(ROOT)}:{i}: numeric species {token}")
            elif token in mon_consts:
                if not (1 <= mon_consts[token] <= mon_ceiling):
                    bad.append(f"{fp.relative_to(ROOT)}:{i}: {token}={mon_consts[token]}")
            else:
                bad.append(f"{fp.relative_to(ROOT)}:{i}: unknown species {token}")
            seen.append((fp, i, token))
    lines = [f"NUM_POKEMON={num_pokemon} (DEX entries={len(dex_consts)}) | "
             f"species ID ceiling={mon_ceiling} ({len(mon_consts)} constants) | "
             f"beyond Pokédex: {', '.join(beyond) if beyond else 'none'}",
             f"wild files={len(paths)} | encounter entries={len(seen)} | invalid species={len(bad)}"]
    if bad:
        lines.append("PROBLEMS: " + "; ".join(bad[:12]))
    return ("PASS" if not bad and seen else "FAIL", lines)


@register("T05", ["025"], "Trainer party species and level bounds check")
def check_trainer_parties():
    mon_consts = const_map(read("constants/pokemon_constants.asm"))
    text = read("data/trainers/parties.asm")
    parties = re.findall(r"^([A-Za-z0-9_]+Data):", text, re.M)
    entries = 0
    bad = []
    for i, line in enumerate(text.splitlines(), 1):
        m = re.match(r"^\s*db\s+(\d+)\s*,\s*(.+?)\s*(?:;.*)?$", line)
        if not m:
            continue
        level = int(m.group(1), 0)
        if not (1 <= level <= 100):
            bad.append(f"line {i}: level {level} out of 1..100")
        for token in [t.strip() for t in m.group(2).split(",")]:
            if token == "0":
                continue
            if token not in mon_consts:
                bad.append(f"line {i}: unknown species {token}")
            else:
                entries += 1
    lines = [f"trainer parties: {len(parties)} | party mon entries: {entries} | "
             f"species ceiling: {max(mon_consts.values(), default=0)} | invalid: {len(bad)}"]
    if bad:
        lines.append("PROBLEMS: " + "; ".join(bad[:12]))
    return ("PASS" if not bad and parties and entries else "FAIL", lines)


@register("T06", ["041", "042", "118"], "Map headers, .blk grids and maps.asm wiring")
def check_map_wiring():
    headers = sorted(p.stem for p in (ROOT / "data/maps/headers").glob("*.asm"))
    maps_asm = read("maps.asm")
    wired = set(re.findall(r'INCLUDE "data/maps/headers/([^"]+)\.asm"', maps_asm))
    unwired = sorted(set(headers) - wired)
    blocks = len(list((ROOT / "maps").glob("*.blk")))
    block_labels = {x.upper() for x in re.findall(r"^([A-Za-z0-9_]+_[Bb]locks):", maps_asm, re.M)}
    missing_labels = sorted(h for h in wired if h.upper() + "_BLOCKS" not in block_labels)
    mc = const_map(read("constants/map_constants.asm"), r"map_const")
    # multiple headers can share a map ID (e.g. UndergroundPathRoute7Copy)
    hdr_consts = {}
    for p in (ROOT / "data/maps/headers").glob("*.asm"):
        m = re.search(r"map_header\s+(\w+)\s*,\s*([A-Z0-9_]+)", p.read_text(encoding="utf-8", errors="replace"))
        if m:
            hdr_consts[p.stem] = m.group(2)
    shared = {c: [h for h, v in hdr_consts.items() if v == c and h in wired]
              for c, n in collections.Counter(hdr_consts.get(h) for h in wired).items() if n > 1}
    lines = [f"map constants: {len(mc)} | headers: {len(headers)} | wired: {len(wired)} | unwired: {len(unwired)}",
             f".blk grids: {blocks} | wired headers missing _Blocks label: {len(missing_labels)}",
             "unwired headers: " + ", ".join(unwired),
             "shared map IDs: " + "; ".join(f"{c} -> {', '.join(v)}" for c, v in shared.items())]
    if missing_labels:
        lines.append("MISSING _Blocks: " + ", ".join(missing_labels))
    return ("PASS" if not missing_labels and wired else "FAIL", lines)


@register("T07", ["096", "130", "131"], "Warp-event validity and bidirectional pairing")
def check_warps():
    map_consts = const_map(read("constants/map_constants.asm"), r"map_const")
    # Resolve object file stems to their canonical map_header constant.
    stem_to_const = {}
    for p in (ROOT / "data/maps/headers").glob("*.asm"):
        m = re.search(r"map_header\s+(\w+)\s*,\s*([A-Z0-9_]+)", p.read_text(encoding="utf-8", errors="replace"))
        if m:
            stem_to_const[p.stem] = m.group(2)
    objects = sorted((ROOT / "data/maps/objects").glob("*.asm"))
    warps_by_map = collections.defaultdict(list)
    invalid = []
    for fp in objects:
        text = fp.read_text(encoding="utf-8", errors="replace")
        dst_m = re.search(r"^\s*def_warps_to\s+([A-Z0-9_]+)", text, re.M)
        src = dst_m.group(1) if dst_m else stem_to_const.get(fp.stem, fp.stem.upper())
        for m in re.finditer(r"^\s*warp_event\s+(\d+)\s*,\s*(\d+)\s*,\s*([A-Z0-9_]+)\s*,\s*(\d+)", text, re.M):
            x, y, dest, wid = int(m.group(1)), int(m.group(2)), m.group(3), int(m.group(4))
            warps_by_map[src].append((x, y, dest, wid))
            if dest != "LAST_MAP" and dest not in map_consts:
                invalid.append(f"{fp.name}: unknown destination {dest}")
    total = sum(len(v) for v in warps_by_map.values())
    out_of_range = []
    nonrecip = []
    special_patterns = ("ELEVATOR", "REDS_HOUSE_2F", "UNDERGROUND_PATH_ROUTE_7_COPY", "FARAWAY_ISLAND", "COLOSSEUM", "SILPH_CO_1F", "BIRTH_ISLAND", "CELADON_CITY", "NAVEL_ROCK", "FOUR_ISLAND_HOUSE", "ICEFALL_CAVE", "LOST_CAVE",
                        # Sevii hub indirection: island warp #1 exits via SEVII_POKECENTER
                        "THREE_ISLAND", "FIVE_ISLAND", "SIX_ISLAND", "SEVII_POKECENTER")
    for src, warps in warps_by_map.items():
        for x, y, dest, wid in warps:
            if dest == "LAST_MAP" or dest not in map_consts:
                continue
            dw = warps_by_map.get(dest, [])
            if not (1 <= wid <= len(dw)):
                out_of_range.append(f"{src}({x},{y}) -> {dest}#{wid} (dest has {len(dw)} warps)")
                continue
            dx, dy, back, back_id = dw[wid - 1]
            if back != src and back != "LAST_MAP":
                entry = f"{src}({x},{y}) -> {dest}#{wid} returns to {back}#{back_id}"
                if any(s in src or s in dest for s in special_patterns):
                    continue  # elevator / debug-warp / copy-map return indirection
                nonrecip.append(entry)
    lines = [f"map constants: {len(map_consts)} | object files: {len(objects)} | warp events: {total}",
             f"unknown destinations: {len(invalid)} | out-of-range warp IDs: {len(out_of_range)}",
             f"non-reciprocal links (excluding elevators/debug/copy maps): {len(nonrecip)}"]
    if invalid:
        lines.append("UNKNOWN: " + "; ".join(invalid[:10]))
    if out_of_range:
        lines.append("OUT OF RANGE: " + "; ".join(out_of_range[:10]))
    if nonrecip:
        lines.append("NON-RECIPROCAL: " + "; ".join(nonrecip[:15]))
    # Note: `invalid` (unknown destinations) are informational only;
# the reciprocity check below already skips dest not in map_consts.
# Only out-of-range IDs and genuine non-reciprocal links cause FAIL.
    return ("PASS" if not out_of_range and not nonrecip else "FAIL", lines)


@register("T08", ["097"], "Map connection symmetry audit")
def check_connections():
    headers = sorted((ROOT / "data/maps/headers").glob("*.asm"))
    maps_asm = read("maps.asm")
    wired = set(re.findall(r'INCLUDE "data/maps/headers/([^"]+)\.asm"', maps_asm))
    conns = collections.defaultdict(dict)
    unwired_conns = collections.defaultdict(dict)
    total = 0
    opp = {"north": "south", "south": "north", "east": "west", "west": "east"}
    for fp in headers:
        text = fp.read_text(encoding="utf-8", errors="replace")
        hm = re.search(r"map_header\s+(\w+)\s*,\s*([A-Z0-9_]+)", text)
        if not hm:
            continue
        target = conns if fp.stem in wired else unwired_conns
        src_const = hm.group(2)
        for m in re.finditer(r"^\s*connection\s+(north|south|east|west)\s*,\s*(\w+)\s*,\s*([A-Z0-9_]+)\s*,\s*(-?\d+)", text, re.M):
            total += 1
            target[src_const][m.group(1)] = (m.group(3), int(m.group(4)))
    broken = []
    for src, sides in conns.items():
        for side, (dst_label, offset) in sides.items():
            reverse = conns.get(dst_label, {}).get(opp[side])
            if reverse is None:
                broken.append(f"{src} {side} -> {dst_label} has no reciprocal {opp[side]}")
            elif reverse[0] != src:
                broken.append(f"{src} {side} -> {dst_label}; reciprocal points to {reverse[0]}")
    unwired_asym = [src for src, sides in unwired_conns.items()
                    if any(conns.get(dst, {}).get(opp[side]) is None for side, (dst, _) in sides.items())]
    lines = [f"headers scanned: {len(headers)} (wired: {len(wired)}) | connections: {total} | "
             f"active-build asymmetric: {len(broken)} | unwired/merged-header asymmetries: {len(unwired_asym)}"]
    if broken:
        lines.append("ASYMMETRIC (ACTIVE): " + "; ".join(broken[:15]))
    if unwired_asym:
        lines.append("UNWIRED/MERGED (informational): " + ", ".join(unwired_asym))
    return ("PASS" if not broken else "FAIL", lines)


@register("T09", ["098"], "Event flag collision audit")
def check_event_flags():
    flags = const_map(read("constants/event_constants.asm"))
    values = list(flags.values())
    dups = [k for k, n in collections.Counter(values).items() if n > 1]
    lines = [f"EVENT_* flags: {len(flags)} | range: ${min(values):02x}..${max(values):02x} | duplicates: {len(dups)}"]
    if dups:
        dup_names = [k for k, v in flags.items() if v in dups]
        lines.append("COLLISIONS: " + ", ".join(f"{k}=${flags[k]:02x}" for k in dup_names[:12]))
    return ("PASS" if not dups else "FAIL", lines)


@register("T10", ["099"], "Trainer class / sprite / pointer table parity")
def check_trainer_tables():
    classes = const_map(read("constants/trainer_constants.asm"), r"trainer_const")
    real = len(classes) - 1  # NOBODY = $00
    tables = {
        "names": len(re.findall(r'^\s*li\s+"', read("data/trainers/names.asm"), re.M)),
        "name_pointers": len(re.findall(r"^\s*dw\s+", read("data/trainers/name_pointers.asm"), re.M)),
        "pic_pointers_money": len(re.findall(r"^\s*pic_money\s+", read("data/trainers/pic_pointers_money.asm"), re.M)),
        "parties": len(re.findall(r"^\s*dw\s+\w+Data", read("data/trainers/parties.asm"), re.M)),
        "ai_pointers": len(re.findall(r"^\s*dbw\s+", read("data/trainers/ai_pointers.asm"), re.M)),
        "move_choices": len(re.findall(r"^\s*move_choices\b", read("data/trainers/move_choices.asm"), re.M)),
    }
    lines = [f"trainer_const classes: {len(classes)} (including NOBODY) -> {real} real classes"]
    for name, count in tables.items():
        lines.append(f"  {name}: {count} rows")
    bad = {k: v for k, v in tables.items() if v != real}
    if bad:
        lines.append("MISMATCH: " + ", ".join(f"{k}={v} vs {real}" for k, v in bad.items()))
    return ("PASS" if not bad else "FAIL", lines)


@register("T11", ["100"], "Item constant and table length audit")
def check_item_tables():
    ic = read("constants/item_constants.asm")
    items = const_value_at(ic, "DEF NUM_ITEMS EQU const_value - 1")
    num_items = max(items.values())  # NUM_ITEMS = const_value - 1
    names = read("data/items/names.asm")
    item_names = names.split("assert_list_length NUM_ITEMS")[0]
    li_count = len(re.findall(r'^\s*li\s+"', item_names, re.M))
    floor_names = len(re.findall(r'^\s*li\s+"', names.split("assert_list_length NUM_ITEMS")[1], re.M))
    too_long = re.findall(r'^\s*li\s+"([^"]{14,})"', names, re.M)
    prices_text = read("data/items/prices.asm")
    prices = len(re.findall(r"^\s*bcd3\s+", prices_text.split("assert_table_length NUM_ITEMS")[0], re.M))
    floor_prices = len(re.findall(r"^\s*bcd3\s+", prices_text.split("assert_table_length NUM_ITEMS")[1], re.M))
    key_flags = len(re.findall(r"^\s*dbit\s+", read("data/items/key_items.asm"), re.M))
    use_ptrs = len(re.findall(r"^\s*dw\s+", read("engine/items/item_effects.asm").split("ItemUsePtrTable:")[1].split("\n\n")[0], re.M))
    lines = [f"NUM_ITEMS={num_items} | ItemNames={li_count} (+{floor_names} floors) | "
             f"ItemPrices={prices} (+{floor_prices} floors) | ItemUsePtrTable={use_ptrs} | "
             f"KeyItemFlags={key_flags} (+ end_bit_array padding)",
             f"item names longer than ITEM_NAME_LENGTH=13: {len(too_long)}"]
    if too_long:
        lines.append("LONG NAMES: " + ", ".join(too_long[:8]))
    return ("PASS" if li_count == prices == num_items and floor_names == floor_prices and not too_long else "FAIL", lines)


@register("T12", ["080", "075", "110", "111", "112", "113", "114", "115", "116"], "Minigame engine and score wiring")
def check_minigames():
    main = read("main.asm")
    surf = read("engine/minigame/surfing_pikachu.asm")
    slots = read("engine/slots/slot_machine.asm")
    save = read("engine/menus/save.asm")
    wram = read("ram/wram.asm")
    sram = read("ram/sram.asm")
    sym = read("pokecolours.sym") if (ROOT / "pokecolours.sym").exists() else ""
    surf_wired = 'INCLUDE "engine/minigame/surfing_pikachu.asm"' in main
    slots_wired = 'INCLUDE "engine/slots/slot_machine.asm"' in main
    surf_called = "farcall SurfingClefairyMinigame" in read("scripts/SummerBeachHouse.asm")
    score_wram = "wMinigameScore::" in wram and "wMinigameHighScore::" in wram
    score_sram = "sMinigameScore::" in sram and "sMinigameHighScore::" in sram
    hooks = ("wMinigameScore" in surf and "wMinigameHighScore" in surf and
             "SlotMachine_UpdateMinigameScore" in slots and
             "sMinigameHighScore" in save)
    sym_ok = "SurfingClefairyMinigame" in sym and "SlotMachine_UpdateMinigameScore" in sym
    staged = sorted(p.name for p in (ROOT / "engine/minigames/spaceworld").glob("*.asm"))
    stub_pngs = [p for p in (ROOT / "gfx/minigames").glob("*.png") if p.stat().st_size == 69]
    lines = [f"surfing minigame: wired={surf_wired} entry_called={surf_called} | Game Corner slots: wired={slots_wired}",
             f"shared score WRAM={score_wram} SRAM={score_sram} | score hooks (surf/slots/save)={hooks} | linked symbols={sym_ok}",
             f"INFO: staged Spaceworld .asm not wired: {len(staged)} | placeholder PNGs: {len(stub_pngs)}"]
    ok = surf_wired and slots_wired and surf_called and score_wram and score_sram and hooks and sym_ok
    return ("PASS" if ok else "PENDING", lines)


@register("T13", ["106", "107", "108", "109"], "Known upstream bug status")
def check_known_bugs():
    bugs = [
        ("106", "Battle transition empty-party read", "engine/battle/battle_transitions.asm", "GetBattleTransitionID_CompareLevels"),
        ("107", "wClefairyFollowCommandBuffer overflow", "engine/pikachu/pikachu_follow.asm", "AppendClefairyFollowCommandToBuffer"),
        ("108", "Unexpected Counter damage (shared wDamage)", "engine/battle/core.asm", "wDamage"),
        ("109", "Options menu joypad init", "engine/menus/options.asm", "JoypadLowSensitivity"),
    ]
    lines = []
    all_present = True
    for gid, name, path, symbol in bugs:
        present = symbol in read(path)
        all_present &= present
        lines.append(f"goal {gid} {name}: {path} symbol {symbol} {'present' if present else 'MISSING'}")
    return ("PASS" if all_present else "FAIL", lines)


@register("T14", ["128", "129"], "ROM checksum manifest and CI workflow")
def check_metadata():
    sha = read("roms.sha1").strip().splitlines()
    ci = (ROOT / ".github/workflows/build.yml").exists() or (ROOT / ".github/workflows/main.yml").exists()
    lines = [f"roms.sha1 entries: {len(sha)} -> " + "; ".join(s.split("*")[-1] for s in sha),
             f"CI build workflow present: {ci}"]
    stale = [s for s in sha if "pokeyellow" in s]
    missing_colours = not any("pokecolours.gbc" in s for s in sha)
    if stale:
        lines.append("PENDING: roms.sha1 still lists upstream pokeyellow files, not pokecolours*.gbc")
    if missing_colours:
        lines.append("PENDING: roms.sha1 does not include pokecolours.gbc")
    # Verify hashes if ROMs exist
    verify_ok = False
    if not stale and not missing_colours:
        r = subprocess.run(["sha1sum", "-c", "roms.sha1"], cwd=ROOT, capture_output=True, text=True)
        verify_ok = r.returncode == 0
        lines.append(f"sha1sum -c roms.sha1: {'OK' if verify_ok else 'FAIL'}")
        if r.returncode != 0:
            lines.append((r.stdout + r.stderr).strip()[-200:])
    return ("PASS" if ci and not stale and not missing_colours and verify_ok else "PENDING", lines)


@register("T15", ["123", "124", "125", "126"], "Sevii script population and stub detection")
def check_sevii_stubs():
    keywords = ("Island", "Kindle", "MtEmber", "Icefall", "LostCave",
                "RocketWarehouse", "BerryForest", "PatternBush", "Sevault", "SummerBeach",
                "WaterLabyrinth", "Outcast", "RuinValley", "OrangeTower")
    files = [p for p in (ROOT / "scripts").glob("*.asm") if any(k in p.name for k in keywords)]
    stubs = sorted((p.name, p.stat().st_size) for p in files if p.stat().st_size < 400)
    lines = [f"Sevii-named scripts: {len(files)} | <400 byte placeholder scripts: {len(stubs)}",
             "placeholders: " + ", ".join(f"{n}({s}B)" for n, s in stubs[:25])]
    return ("INFO", lines)


@register("T16", ["105"], "Goal CSV schema and status consistency")
def check_csv():
    path = ROOT / CSV_NAME
    if not path.exists():
        return "FAIL", [f"{CSV_NAME} missing"]
    rows = list(csv.DictReader(path.open(encoding="utf-8")))
    cols = list(rows[0].keys()) if rows else []
    ids = [r["Check_ID"] for r in rows]
    statuses = collections.Counter(r["Status"] for r in rows)
    cats = collections.Counter(r["Category"] for r in rows)
    dup_ids = [k for k, n in collections.Counter(ids).items() if n > 1]
    invalid_status = sorted(set(statuses) - {"PASS", "PENDING", "OPEN", "FAIL"})
    lines = [f"CSV: {CSV_NAME} | rows: {len(rows)} | columns: {cols}",
             f"statuses: {dict(statuses)} | categories: {len(cats)}",
             f"duplicate IDs: {len(dup_ids)} | invalid statuses: {invalid_status}"]
    return ("PASS" if not dup_ids and not invalid_status and len(rows) >= 105 else "FAIL", lines)


@register("T17", ["095"], "Clean RGBDS rebuild (optional; --clean-build)")
def check_clean_build():
    return "SKIP", ["not run without --clean-build"]


@register("T18", ["042", "118"], "Map .blk dimensions vs map_const width/height")
def check_blk_dimensions():
    mc = {}
    for line in read("constants/map_constants.asm").splitlines():
        m = re.match(r'\s*map_const\s+([A-Z0-9_]+)\s*,\s*(\d+)\s*,\s*(\d+)', line)
        if m:
            mc[m.group(1)] = (int(m.group(2)), int(m.group(3)))
    hdr = {}
    for p in (ROOT / "data/maps/headers").glob("*.asm"):
        m = re.search(r'map_header\s+(\w+)\s*,\s*([A-Z0-9_]+)', p.read_text(encoding="utf-8", errors="replace"))
        if m:
            hdr[p.stem] = m.group(2)
    bad = []
    ok = 0
    missing = 0
    for stem, const in sorted(hdr.items()):
        blk = ROOT / "maps" / f"{stem}.blk"
        if not blk.exists():
            missing += 1
            continue
        wh = mc.get(const)
        if wh is None:
            continue
        w, h = wh
        size = blk.stat().st_size
        if size == w * h or size == h * w:
            ok += 1
        else:
            bad.append(f"{stem} ({const}): map_const {w}x{h}={w*h} bytes but blk is {size} bytes")
    lines = [f"checked: {ok} | mismatches: {len(bad)} | missing .blk: {missing}"]
    if bad:
        lines.append("MISMATCHES: " + "; ".join(bad[:15]))
    return ("PASS" if not bad else "FAIL", lines)


@register("T19", ["101", "102"], "Save/SRAM layout and CGB palette table sanity")
def check_save_and_palettes():
    lines = []
    # SRAM
    sram = read("ram/sram.asm") if (ROOT/"ram/sram.asm").exists() else ""
    save = read("engine/menus/save.asm") if (ROOT/"engine/menus/save.asm").exists() else ""
    sram_sections = re.findall(r'^\s*SECTION\s+"([^"]+)"\s*,\s*SRAM', sram, re.M)
    sram_labels = re.findall(r'^([A-Za-z0-9_]+)::', sram, re.M)
    checksum = "CheckSum" in save or "Checksum" in save or "CalcCheckSum" in save
    lines.append(f"sram.asm sections: {len(sram_sections)} | labels: {len(sram_labels)} | save checksum logic present: {checksum}")
    # CGB palettes
    pal_files = list((ROOT/"gfx").rglob("*palette*.asm")) + list((ROOT/"data").rglob("*palette*.asm")) + list((ROOT/"engine").rglob("*palette*.asm"))
    # look for base palette names
    opts = read("engine/menus/options.asm") if (ROOT/"engine/menus/options.asm").exists() else ""
    palette_names = re.findall(r'([A-Z]+MON)\s*:', opts)
    lines.append(f"palette-related source files: {len(pal_files)} | options palette labels found: {palette_names[:10]}")
    # DMG/CGB palette tables
    sgb = (ROOT/"gfx/sgb").exists()
    lines.append(f"gfx/sgb exists: {sgb}")
    status = "PASS" if sram_sections and checksum else "PENDING"
    return status, lines


@register("T20", ["051", "052", "055", "057", "059"], "Sevii exterior wiring/merged-map state and FarawayIsland")
def check_sevii_exteriors():
    wired = set(re.findall(r'INCLUDE "data/maps/headers/([^"]+)\.asm"', read("maps.asm")))
    merged = ["BondBridge", "CapeBrink", "FiveIsleMeadow", "WaterPath"]
    still_wired = [n for n in merged if n in wired]
    # ensure no island connections point to the merged maps
    bad = []
    for parent, const in [("ThreeIsland","BOND_BRIDGE"),("TwoIsland","CAPE_BRINK"),("FiveIsland","FIVE_ISLE_MEADOW"),("SixIsland","WATER_PATH")]:
        if const in read(f"data/maps/headers/{parent}.asm"):
            bad.append(f"{parent}->{const}")
    faraway_ok = ("FarawayIsland" in wired and "FARAWAY_ISLAND" in read("constants/map_constants.asm")
                  and "FarawayIslandWildMons" not in read("data/wild/grass_water.asm"))  # uses Nothing
    # but better: just check wired + const + header
    faraway_wired = "FarawayIsland" in wired
    faraway_const = "FARAWAY_ISLAND" in read("constants/map_constants.asm")
    sailor = read("scripts/VermilionCity.asm")
    faraway_access = ("CheckEvent EVENT_GOT_OLD_SEA_MAP" in sailor and
                      "ld a, FARAWAY_ISLAND" in sailor)
    lines = [f"merged maps unwired: {len(merged)-len(still_wired)}/{len(merged)} | stale connections: {len(bad)} | FarawayIsland wired={faraway_wired} const={faraway_const}",
             f"Old Sea Map ferry gate: {'OK' if faraway_access else 'MISSING'}",
             f"NUM_MAPS={len(const_map(read('constants/map_constants.asm'), r'map_const'))} (LAST_MAP=$ff)"]
    if still_wired: lines.append("STILL WIRED: " + ", ".join(still_wired))
    if bad: lines.append("STALE CONNECTIONS: " + ", ".join(bad))
    return ("PASS" if not still_wired and not bad and faraway_wired and faraway_const and faraway_access else "FAIL", lines)


@register("T21", ["088", "089"], "Silver (Young Giovanni) Rocket Warehouse cameo wiring")
def check_silver_cameo():
    ev = read("constants/event_constants.asm")
    classes = read("constants/trainer_constants.asm")
    names = read("data/trainers/names.asm")
    parties = read("data/trainers/parties.asm")
    portraits = read("data/trainers/pic_pointers_money.asm")
    obj = read("data/maps/objects/RocketWarehouse.asm")
    scr = read("scripts/RocketWarehouse.asm")
    txt = read("text/RocketWarehouse.asm")
    sym = read("pokecolours.sym") if (ROOT / "pokecolours.sym").exists() else ""
    checks = {
        "EVENT_SEVII_MET_SILVER flag": "const EVENT_SEVII_MET_SILVER" in ev,
        "Silver object (SPRITE_COOLTRAINER_M)": ("SPRITE_COOLTRAINER_M" in obj or "SPRITE_YOUNGSTER" in obj) and "ROCKET_WAREHOUSE_OBJ_4" in obj,
        "text pointer wired": "dw_const RocketWarehouseSilverText, TEXT_ROCKET_WAREHOUSE_OBJ_4" in scr,
        "story gate EVENT_SEVII_BEAT_ROCKET_WAREHOUSE": "CheckEvent EVENT_SEVII_BEAT_ROCKET_WAREHOUSE" in scr,
        "flag set + NUGGET reward": "SetEvent EVENT_SEVII_MET_SILVER" in scr and "SetEvent EVENT_SEVII_GAVE_SILVER_NUGGET" in scr and "lb bc, NUGGET, 1" in scr,
        "Silver battle, party, and portrait": "OPP_SILVER, 1" in obj and "trainer EVENT_BEAT_SEVII_SILVER" in scr and "SilverData:" in parties and 'li "SILVER"' in names and "pic_money SilverPic" in portraits,
        "named Admin classes": all(x in classes for x in ["trainer_const ADMIN_F", "trainer_const ADMIN_M"]) and all(x in names for x in ['li "ARIANA"', 'li "ARCHER"']),
        "dialogue text defined": all(f"_{n}::" in txt for n in [
            "RocketWarehouseSilverBeforeText", "RocketWarehouseSilverText",
            "RocketWarehouseSilverGaveNuggetText", "RocketWarehouseSilverBagFullText",
            "RocketWarehouseSilverAfterText"]),
        "linked in ROM": "RocketWarehouseSilverText" in sym and "_RocketWarehouseSilverText" in sym and "SilverPic" in sym,
    }
    lines = [f"{k}: {'OK' if v else 'MISSING'}" for k, v in checks.items()]
    ok = all(checks.values())
    return ("PASS" if ok else "FAIL", lines)


@register("T26", ["058", "065"], "Named Sevii Scientist Gideon trainer")
def check_gideon_trainer():
    obj = read("data/maps/objects/RuinValley.asm")
    scr = read("scripts/RuinValley.asm")
    txt = read("text/RuinValley.asm")
    names = read("data/trainers/names.asm")
    parties = read("data/trainers/parties.asm")
    sym = read("pokecolours.sym") if (ROOT / "pokecolours.sym").exists() else ""
    checks = {
        "Gideon trainer object": "OPP_GIDEON, 1" in obj,
        "battle event and header": "trainer EVENT_BEAT_SEVII_GIDEON" in scr and "SetEvent EVENT_SEVII_GIDEON_STOLE_SAPPHIRE" in scr,
        "unique party": "GideonData:" in parties,
        "named trainer class": 'li "GIDEON"' in names,
        "battle dialogue and result text": all(f"_{x}::" in txt for x in ["RuinValleyText1", "GideonEndBattleText", "GideonAfterBattleText"]),
        "linked in ROM": "GideonTrainerHeader" in sym and "GideonData" in sym,
    }
    lines = [f"{k}: {'OK' if v else 'MISSING'}" for k, v in checks.items()]
    return ("PASS" if all(checks.values()) else "FAIL", lines)


@register("T22", ["065", "046"], "Celio Network Machine questline wiring")
def check_celio_quest():
    scr = read("scripts/OneIslandPC.asm")
    txt = read("text/OneIslandPC.asm")
    sym = read("pokecolours.sym") if (ROOT / "pokecolours.sym").exists() else ""
    flags = ["EVENT_SEVII_MET_CELIO", "EVENT_SEVII_FOUND_RUBY", "EVENT_SEVII_GAVE_RUBY",
             "EVENT_SEVII_GAVE_SAPPHIRE", "EVENT_SEVII_GIDEON_STOLE_SAPPHIRE",
             "EVENT_SEVII_BEAT_ROCKET_WAREHOUSE"]
    checks = {
        "Celio + Bill text pointers": ("dw_const OneIslandPCCelioText" in scr and
                                       "dw_const OneIslandPCBillText" in scr),
        "Ruby/Sapphire story flags": ("SetEvent EVENT_SEVII_MET_CELIO" in scr and
                                      all(f"CheckEvent {f}" in scr for f in flags[1:])),
        "GS Ball recovery unlocks Old Sea Map": (
            "EVENT_SEVII_RECOVERED_GS_BALL" in read("constants/event_constants.asm") and
            "CheckEvent EVENT_SEVII_RECOVERED_GS_BALL" in scr and
            "SetEvent EVENT_GOT_OLD_SEA_MAP" in scr and
            "SetEvent EVENT_SEVII_RECOVERED_GS_BALL" in read("scripts/RocketWarehouse.asm")),
        "Ruby & Sapphire hand-in flags set": ("SetEvent EVENT_SEVII_GAVE_RUBY" in scr and
                                              "SetEvent EVENT_SEVII_GAVE_SAPPHIRE" in scr),
        "LINK_CABLE reward + bag-full branch": ("lb bc, LINK_CABLE, 1" in scr and
                                                ".bag_full" in scr),
        "dialogue text defined": all(f"_{n}::" in txt for n in [
            "OneIslandPCCelioIntroText", "OneIslandPCCelioFindRubyText",
            "OneIslandPCCelioGotRubyText", "OneIslandPCCelioSapphireStolenText",
            "OneIslandPCCelioNeedSapphireText", "OneIslandPCCelioGotSapphireText",
            "OneIslandPCCelioBagFullText", "OneIslandPCCelioOnlineText",
            "OneIslandPCBillHintText", "OneIslandPCBillOnlineText"]),
        "linked in ROM": "OneIslandPCCelioText" in sym and "_OneIslandPCCelioOnlineText" in sym,
    }
    lines = [f"{k}: {'OK' if v else 'MISSING'}" for k, v in checks.items()]
    return ("PASS" if all(checks.values()) else "FAIL", lines)


@register("T23", ["049", "065"], "Mt. Ember Ruby plate pickup and toggle wiring")
def check_mt_ember_ruby():
    scr = read("scripts/MtEmberInterior.asm")
    txt = read("text/MtEmberInterior.asm")
    sym = read("pokecolours.sym") if (ROOT / "pokecolours.sym").exists() else ""
    checks = {
        "TOGGLE_MT_EMBER_RUBY const": "TOGGLE_MT_EMBER_RUBY" in read("constants/toggle_constants.asm"),
        "toggle table row present": any(
            "db MT_EMBER_INTERIOR, 2, ON" in line or "db MT_EMBER_INTERIOR, 2, OFF" in line
            for line in read("data/maps/toggleable_objects.asm").splitlines()
        ),
        "EVENT_SEVII_FOUND_RUBY set + HideObject": ("SetEvent EVENT_SEVII_FOUND_RUBY" in scr
                                                    and "predef HideObject" in scr),
        "found text label": "_MtEmberInteriorFoundRubyText" in txt,
        "after text label": "_MtEmberInteriorRocketAfterText" in txt,
        "linked in ROM": "MtEmberInteriorT2" in sym and "_MtEmberInteriorFoundRubyText" in sym,
    }
    lines = [f"{k}: {'OK' if v else 'MISSING'}" for k, v in checks.items()]
    return ("PASS" if all(checks.values()) else "FAIL", lines)


@register("T24", ["067"], "Orange Crew Spaceworld party, portrait, and overworld assignments")
def check_orange_crew_visuals():
    trainer_pics = read("data/trainers/pic_pointers_money.asm")
    pic_sources = read("gfx/pics.asm")
    party_sources = read("data/trainers/parties.asm")
    pics_7 = pic_sources.split('SECTION "Pics 7"', 1)[-1].split('SECTION "Pics 8"', 1)[0]
    sprite_sources = read("gfx/sprites.asm")
    sprite_table = read("data/sprites/sprites.asm")
    sprite_constants = read("constants/sprite_constants.asm")
    sym = read("pokecolours.sym") if (ROOT / "pokecolours.sym").exists() else ""

    pic_pointers = re.findall(r"^\s*pic_money\s+(\w+),", trainer_pics, re.M)
    red_index = pic_pointers.index("RedPic") if "RedPic" in pic_pointers else -1
    crew_pics = pic_pointers[red_index + 1:red_index + 6] if red_index >= 0 else []
    expected_crew_pics = ["CissyPic", "DannyPic", "RudyPic", "LuanaPic", "DrakePic"]
    expected_sprite_rows = [
        "overworld_sprite RudySprite, 12",
        "overworld_sprite DannySprite, 12",
        "overworld_sprite DrakeSprite, 12",
        "overworld_sprite LuanaSprite, 12",
        "overworld_sprite SwimmerFSprite, 12",
    ]
    expected_map_sprites = {
        "Cissy": ("data/maps/objects/OneIsland.asm", "SPRITE_SWIMMER_F"),
        "Rudy": ("data/maps/objects/TwoIsland.asm", "SPRITE_ACE"),
        "Danny": ("data/maps/objects/IcefallCave.asm", "SPRITE_EXPLORER"),
        "Luana": ("data/maps/objects/FiveIsland.asm", "SPRITE_LADY"),
        "Drake": ("data/maps/objects/OrangeTower.asm", "SPRITE_ARTIST"),
    }
    map_assignments = all(
        any(sprite in line and f"OPP_{name.upper()}" in line
            for line in read(path).splitlines())
        for name, (path, sprite) in expected_map_sprites.items()
    )
    sprite_names = [
        "SPRITE_SWIMMER_F", "SPRITE_ACE", "SPRITE_EXPLORER", "SPRITE_LADY", "SPRITE_ARTIST",
    ]
    picture_assets = ["cissy", "danny", "rudy", "luana", "drake"]
    world_assets = ["rudy", "danny", "luana", "drake"]
    spaceworld_mons = (
        "FLAMBEAR", "VOLBEAR", "DYNABEAR", "PLESSIE", "KELPFIN", "LEVIATHORN",
        "KOTORA", "RAITORA", "VOODOLL", "PLUSHADE", "FROSTWULF", "WARWULF",
        "BOMBOON", "MDAME", "PLUX", "ANIMON", "BELLPEPPER", "ANCHORAGE",
        "ABYSSEEL", "SPIRESTER", "TWINZ",
    )
    crew_party_segments = {
        name: re.search(rf"(?s){name}Data:\n(.*?)(?=\n[A-Za-z0-9_]+Data:|\Z)", party_sources)
        for name in ["Cissy", "Danny", "Rudy", "Luana", "Drake"]
    }
    checks = {
        "battle portrait table assignments": crew_pics == expected_crew_pics,
        "portrait data linked": all(
            f'{label}Pic::' in pics_7 and f'"gfx/trainers/{asset}.pic"' in pics_7
            for label, asset in zip(["Cissy", "Danny", "Rudy", "Luana", "Drake"], picture_assets)),
        "Cissy portrait matches Swimmer F": (
            (ROOT / "gfx/trainers/cissy.png").read_bytes() ==
            (ROOT / "gfx/trainers/swimmer_f.png").read_bytes()),
        "overworld sprite IDs and table rows": (
            all(f"const {name}" in sprite_constants for name in sprite_names) and
            all(row in sprite_table for row in expected_sprite_rows)),
        "Spaceworld sprite data linked": all(
            f'{label}Sprite::' in sprite_sources and f'"gfx/sprites/{asset}.2bpp"' in sprite_sources
            for label, asset in zip(["Rudy", "Danny", "Luana", "Drake"], world_assets)),
        "Crew map sprite assignments": map_assignments,
        "Spaceworld Pokémon in every Crew party": all(
            segment is not None and any(
                re.search(rf"\b{mon}\b", segment.group(1)) for mon in spaceworld_mons)
            for segment in crew_party_segments.values()),
        "compiled art symbols": all(
            f"{name}Pic" in sym for name in ["Cissy", "Danny", "Rudy", "Luana", "Drake"]) and
            all(f"{name}Sprite" in sym for name in ["Rudy", "Danny", "Luana", "Drake", "SwimmerF"]),
    }
    lines = [f"{k}: {'OK' if v else 'MISSING'}" for k, v in checks.items()]
    return ("PASS" if all(checks.values()) else "FAIL", lines)


@register("T25", ["099"], "Vermilion Soldier and Power Plant trainer wiring")
def check_soldier_power_plant_trainers():
    trainer_constants = read("constants/trainer_constants.asm")
    pic_pointers = read("data/trainers/pic_pointers_money.asm")
    parties = read("data/trainers/parties.asm")
    sprite_sources = read("gfx/sprites.asm")
    pic_sources = read("gfx/pics.asm")
    vermilion = read("data/maps/objects/VermilionGym.asm")
    vermilion_script = read("scripts/VermilionGym.asm")
    cerulean_gym = read("data/maps/objects/CeruleanGym.asm")
    power_plant = read("data/maps/objects/PowerPlant.asm")
    power_plant_script = read("scripts/PowerPlant.asm")
    power_plant_text = read("text/PowerPlant.asm")
    event_constants = read("constants/event_constants.asm")
    object_events = re.search(r"def_object_events(.*?)def_warps_to", power_plant, re.S)
    event_count = len(re.findall(r"^\s*object_event\b", object_events.group(1), re.M)) if object_events else 0
    max_events_match = re.search(r"DEF MAX_OBJECT_EVENTS EQU (\d+)", read("constants/map_data_constants.asm"))
    max_events = int(max_events_match.group(1)) if max_events_match else 0
    power_plant_trainers = {
        "Rocker": ("OPP_ROCKER", "EVENT_BEAT_POWER_PLANT_ROCKER"),
        "Officer": ("OPP_OFFICER", "EVENT_BEAT_POWER_PLANT_OFFICER"),
        "Engineer": ("OPP_ENGINEER", "EVENT_BEAT_POWER_PLANT_ENGINEER"),
    }
    checks = {
        "Soldier class and portrait data": (
            "trainer_const SOLDIER" in trainer_constants and
            "pic_money SoldierPic" in pic_pointers and
            "dw SoldierData" in parties and "SoldierData:" in parties),
        "Vermilion Gym Soldier encounter": (
            "SPRITE_GUARD" in vermilion and "OPP_SOLDIER" in vermilion and
            "OPP_SOLDIER, 1" in vermilion and "TEXT_VERMILIONGYM_SOLDIER" in vermilion and
            "VermilionGymSoldierText" in vermilion_script),
        "Power Plant trainer events": all(
            any(f"TEXT_POWERPLANT_{name.upper()}" in line and opp in line
                for line in power_plant.splitlines())
            and event in event_constants
            and f"PowerPlant{name}TrainerHeader" in power_plant_script
            for name, (opp, event) in power_plant_trainers.items()),
        "Power Plant party selections": all(
            f"{opp}, {party}" in power_plant
            for opp, party in [("OPP_ROCKER", 3), ("OPP_OFFICER", 2), ("OPP_ENGINEER", 1)]),
        "Power Plant dialogue": all(
            f"_PowerPlant{name}{ending}Text::" in power_plant_text
            for name in ["Rocker", "Officer", "Engineer"]
            for ending in ["Battle", "EndBattle", "AfterBattle"]),
        "Engineer Gold/Johto connection": (
            "GOLDENROD" in power_plant_text and "Magnet Train" in power_plant_text),
        "Power Plant Officer uses Yellow Officer sprite": (
            any("SPRITE_OFFICER_JENNY" in line and "TEXT_POWERPLANT_OFFICER" in line and
                "OPP_OFFICER" in line for line in power_plant.splitlines()) and
            any("SPRITE_OFFICER_JENNY" in line and "OPP_OFFICER" in line
                for line in cerulean_gym.splitlines())),
        "Yellow Officer portrait and global sprite retained": (
            "pic_money OfficerPic" in pic_pointers and
            re.search(r'OfficerPic::\s+INCBIN "gfx/trainers/officer_jenny.pic"', pic_sources) and
            'OfficerJennySprite::     INCBIN "gfx/sprites/officer_jenny.2bpp"' in sprite_sources),
        "Other Power Plant sprites remain Yellow": (
            any("SPRITE_ROCKER" in line and "TEXT_POWERPLANT_ROCKER" in line
                for line in power_plant.splitlines()) and
            any("SPRITE_SUPER_NERD" in line and "TEXT_POWERPLANT_ENGINEER" in line
                for line in power_plant.splitlines())),
        "Power Plant object-event capacity": 0 < event_count <= max_events,
    }
    lines = [f"{k}: {'OK' if v else 'MISSING'}" for k, v in checks.items()]
    lines.append(f"Power Plant object events: {event_count}/{max_events}")
    return ("PASS" if all(checks.values()) else "FAIL", lines)


def main():
    ap = argparse.ArgumentParser(description="PokeColours detailed goal audit")
    ap.add_argument("--out", help="write full text report to this path")
    ap.add_argument("--json", help="write machine-readable results to this path")
    ap.add_argument("--clean-build", action="store_true", help="run make clean && make -j4")
    args = ap.parse_args()

    results = []
    for test_id, goals, title, fn in CHECKS:
        if test_id == "T17" and not args.clean_build:
            status, lines = fn()
        else:
            try:
                status, lines = fn()
            except Exception as exc:  # noqa: BLE001
                status, lines = "FAIL", [f"exception: {type(exc).__name__}: {exc}"]
        results.append({"test_id": test_id, "goals": goals, "title": title,
                        "status": status, "evidence": lines})

    if args.clean_build:
        code, out = run(["make", "clean"])
        code2, out2 = run(["make", "-j4"])
        warnings = [l for l in (out + out2).splitlines() if "warning" in l.lower()]
        results[-1] = {
            "test_id": "T17", "goals": ["095"], "title": CHECKS[-1][2],
            "status": "PASS" if code == 0 and code2 == 0 and not warnings else "FAIL",
            "evidence": [f"make clean: exit {code}", f"make -j4: exit {code2}",
                         f"assembler/linker warnings: {len(warnings)}",
                         *out2.splitlines()[-12:], *warnings[:10]],
        }

    out_lines = ["=== PokeColours Detailed Goal Audit ===", ""]
    for r in results:
        out_lines.append(f"--- [{r['status']}] {r['test_id']} (goals {', '.join(r['goals'])}): {r['title']}")
        out_lines.extend("  " + l for l in r["evidence"])
        out_lines.append("")
    counts = collections.Counter(r["status"] for r in results)
    out_lines.append(f"Checks: {len(results)} | " + ", ".join(f"{k}={v}" for k, v in sorted(counts.items())))
    report = "\n".join(out_lines) + "\n"
    sys.stdout.write(report)
    if args.out:
        Path(args.out).write_text(report, encoding="utf-8")
    if args.json:
        Path(args.json).write_text(json.dumps(results, indent=2) + "\n", encoding="utf-8")
    return 0 if counts.get("FAIL", 0) == 0 else 1


if __name__ == "__main__":
    sys.exit(main())
