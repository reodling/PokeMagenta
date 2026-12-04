import re
from sw_config import MONS, OVERRIDES, REPO_ROOT, SW_DIR, map_move

ALLOWED_STONES = {"FIRE_STONE", "WATER_STONE", "THUNDER_STONE", "LEAF_STONE", "MOON_STONE", "SUN_STONE"}
VALID_MONS = {m.upper() for m in MONS}

def parse_sw_ea():
    p = SW_DIR / "data" / "pokemon" / "evos_attacks.asm"
    data, cur, mode = {}, None, None
    for raw in p.read_text().splitlines():
        s = raw.strip()
        if s.startswith("; db EVOLVE_"):
            s = s[2:].strip()
        s = s.split(";")[0].strip()
        if not s:
            continue
        m = re.match(r"^([A-Za-z0-9_]+)EvosAttacks:", s)
        if m:
            cur, mode = m.group(1).lower(), "evos"
            data[cur] = {"evos": [], "moves": []}
            continue
        if cur and s.startswith("db 0"):
            mode = "moves" if mode == "evos" else None
            if mode is None:
                cur = None
            continue
        if cur and s.startswith("db "):
            parts = [v.strip() for v in s[3:].split(",")]
            if mode == "evos":
                data[cur]["evos"].append(parts)
            elif mode == "moves" and len(parts) >= 2 and parts[0].isdigit():
                mv = parts[1].removeprefix("MOVE_")
                data[cur]["moves"].append((int(parts[0]), mv))
    return data

def tr_evos(sw_evos):
    out = []
    for p in sw_evos:
        tgt = p[-1].upper().removeprefix("DEX_")
        if tgt not in VALID_MONS:
            continue
        if p[0] == "EVOLVE_LEVEL" and len(p) >= 3:
            out.append(f"\tdb EVOLVE_LEVEL, {p[1]}, {tgt}")
        elif p[0] == "EVOLVE_ITEM" and len(p) >= 3:
            item = p[1] if p[1] in ALLOWED_STONES else None
            out.append(f"\tdb EVOLVE_ITEM, {item}, 1, {tgt}" if item else f"\tdb EVOLVE_LEVEL, 30, {tgt}")
        elif p[0] == "EVOLVE_TRADE":
            out.append(f"\tdb EVOLVE_ITEM, LINK_CABLE, 1, {tgt}")
        elif p[0] == "EVOLVE_HAPPINESS" and len(p) >= 3:
            out.append(f"\tdb EVOLVE_LEVEL, 28, {tgt}")
    return out

def update_em():
    all_ea = parse_sw_ea()
    em_path = REPO_ROOT / "data" / "pokemon" / "evos_moves.asm"
    text = em_path.read_text()

    # Keep everything up to HonogumaEvosMoves: intact, then rebuild all 21 Spaceworld blocks cleanly
    head = text.split("HonogumaEvosMoves:")[0].rstrip() + "\n\n"
    order = re.findall(r"dw ([A-Za-z0-9_]+)EvosMoves", head)
    sw_order = [m.lower() for m in order if m.lower() in VALID_MONS]

    blocks = []
    for mon in sw_order:
        lbl = f"{mon.capitalize()}EvosMoves:"
        ov, sw = OVERRIDES.get(mon, {}), all_ea.get(mon, {"evos": [], "moves": []})
        evos = ov["evos"] if "evos" in ov else tr_evos(sw["evos"])
        seen, moves = set(), []
        for lvl, mv in (ov.get("moves") or sw["moves"]):
            if lvl > 1:
                m = map_move(mv)
                if m and (lvl, m) not in seen:
                    seen.add((lvl, m))
                    moves.append(f"\tdb {lvl}, {m}")
        blocks.append("\n".join([lbl, "; Evolutions", *evos, "\tdb 0", "; Learnset", *moves, "\tdb 0"]))
        print(f"[OK] {lbl}: {len(evos)} evos, {len(moves)} moves")

    # Update Weepinbell -> Tsubomitto to use SUN_STONE (Sevii-exclusive)
    head = head.replace("db EVOLVE_ITEM, FIRE_STONE, 1, TSUBOMITTO", "db EVOLVE_ITEM, SUN_STONE, 1, TSUBOMITTO")
    em_path.write_text(head + "\n\n".join(blocks) + "\n")

update_em()
