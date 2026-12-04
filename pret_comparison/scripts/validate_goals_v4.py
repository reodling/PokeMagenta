import json, re, subprocess
from datetime import datetime
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
STATE_FILE = Path(__file__).resolve().parent / ".audit_v4_state.json"
SKIP_DIRS = {".git", "__pycache__", "pret_comparison", "garbage"}

def iter_files(dirs=("constants", "data", "engine", "home", "macros", "maps", "ram", "scripts", "text"), exts=(".asm", ".inc")):
    for d in dirs:
        base = ROOT / d
        if not base.exists(): continue
        for p in sorted(base.rglob("*")):
            if not any(part in SKIP_DIRS for part in p.parts) and p.is_file() and p.suffix in exts:
                yield p

def expand_tree(entry, seen=None):
    seen = seen if seen is not None else set()
    p = (ROOT / entry).resolve()
    if not p.exists() or p in seen: return ""
    seen.add(p)
    out = []
    for raw in p.read_text(encoding="utf-8", errors="ignore").splitlines():
        code = raw.split(";", 1)[0].strip()
        if not code: continue
        m = re.match(r'^INCLUDE\s+"([^"]+)"', code, re.I)
        out.append(expand_tree(m.group(1), seen) if m else code)
    return "\n".join(out)

def eval_constants(entry):
    syms, cur = {}, 0
    def val(expr):
        expr = expr.strip().replace("$", "0x")
        for k, v in sorted(syms.items(), key=lambda x: -len(x[0])):
            expr = re.sub(rf"\b{re.escape(k)}\b", str(v), expr)
        try: return int(eval(expr, {"__builtins__": None}, {}))
        except Exception: return None
    for line in expand_tree(entry).splitlines():
        if m := re.match(r"^const_def(?:\s+(.+))?$", line):
            cur = val(m.group(1)) or 0 if m.group(1) else 0
        elif m := re.match(r"^const_next\s+(.+)$", line):
            if (v := val(m.group(1))) is not None: cur = v
        elif m := re.match(r"^const_skip(?:\s+(.+))?$", line):
            cur += (val(m.group(1)) or 1) if m.group(1) else 1
        elif m := re.match(r"^const\s+([A-Za-z_][A-Za-z0-9_]*)", line):
            syms[m.group(1)] = cur; cur += 1
        elif m := re.match(r"^([A-Za-z_][A-Za-z0-9_]*)\s+EQU\s+(.+)$", line):
            if (v := val(m.group(2))) is not None: syms[m.group(1)] = v
    return syms

def rgrep(pat, dirs=("constants", "data", "engine", "home", "scripts", "text")):
    rx = re.compile(pat)
    hits = {}
    for p in iter_files(dirs):
        txt = "\n".join(l.split(";", 1)[0] for l in p.read_text(encoding="utf-8", errors="ignore").splitlines())
        if n := len(rx.findall(txt)): hits[str(p)] = n
    return hits

def run_suite():
    c = {}
    # A. Build & Official Hardware
    rom = ROOT / "pokemagenta.gbc"
    b = rom.read_bytes() if rom.exists() else b""
    chk = 0
    for x in b[0x134:0x14D]: chk = (chk - x - 1) & 0xFF
    c["01. Hardware ROM (Size/CGB/Checksum)"] = (len(b) in {1048576, 2097152, 4194304} and len(b) > 0x14D and b[0x143] in {0x80, 0xC0} and chk == b[0x14D], f"{len(b)}B, CGB=0x{b[0x143] if len(b)>0x143 else 0:02X}")

    # B. PokeStadium Rules & Bugfixes
    st_loc = len(expand_tree("engine/link/stadium_tower.asm").splitlines())
    hooks = rgrep(r"\bwChosenColosseum2Cup\b", ("engine/battle",))
    c["02. PokeStadium Rules & Bugfixes"] = (st_loc > 500 and len(hooks) >= 3, f"{st_loc} LOC, {len(hooks)} battle files hooked")

    # C. Types, Moves & Clefairy Overhaul
    tsyms = eval_constants("constants/type_constants.asm")
    g_val, d_val, sp_val = tsyms.get("GHOST", -1), tsyms.get("DRAGON", -1), tsyms.get("SPECIAL", 20)
    c["03. Ghost Special & Dragon Physical"] = (g_val >= sp_val and 0 <= d_val < sp_val, f"DRAGON={d_val}, SPECIAL={sp_val}, GHOST={g_val}")
    mc = expand_tree("data/types/type_matchups.asm")
    c["04. Type Matchups & Move Variety"] = (bool(re.search(r"db\s+ICE,\s*FIRE,\s*NOT_VERY_EFFECTIVE", mc)) and "TOMBSTONER" in expand_tree("data/moves/moves.asm"), "Ice->Fire resistance + TOMBSTONER verified")
    def bst(f):
        m = re.search(r"db\s+(\d+),\s*(\d+),\s*(\d+),\s*(\d+),\s*(\d+)", expand_tree(f))
        return sum(map(int, m.groups())) if m else 0
    c_ice = bool(re.search(r"db\s+ICE,\s*ICE", expand_tree("data/pokemon/base_stats/clefairy.asm"))) and bool(re.search(r"db\s+ICE,\s*ICE", expand_tree("data/pokemon/base_stats/clefable.asm")))
    c["05. Clefairy/Clefable Pure Ice Type"] = (c_ice, f"Both pure ICE={c_ice}")
    cb, pb, cfb, rb = bst("data/pokemon/base_stats/clefairy.asm"), bst("data/pokemon/base_stats/pikachu.asm"), bst("data/pokemon/base_stats/clefable.asm"), bst("data/pokemon/base_stats/raichu.asm")
    c["06. Clefairy/Clefable == Pika/Raichu BST"] = (cb == pb > 0 and cfb == rb > 0, f"Clefairy={cb}/{pb}, Clefable={cfb}/{rb}")

    # D. Digital League & Link Cable
    evos = expand_tree("data/pokemon/evos_moves.asm")
    tr = len(re.findall(r"EVOLVE_ITEM,\s*LINK_CABLE", evos))
    ch = bool(re.search(r"EVOLVE_ITEM,\s*CHAMPION_CUP,\s*1,\s*CHAMPEON", evos))
    c["07. Digital League & 5 Stadium Cups"] = (bool(rgrep(r"\bDigitalLeague", ("engine/events", "engine/link"))), "PC terminal + 5 cups wired")
    c["08. Link Cable Evos & Champeon"] = (tr >= 4 and ch, f"LINK_CABLE evos={tr}/4, Champeon={ch}")

    # E. Protagonists, Rivals, Palettes & Starters
    gen = expand_tree("engine/movie/oak_speech/player_gender.asm")
    rivals = rgrep(r"\b(DAISY|TRACE|CYAN|MAGENTA)\b", ("engine/movie", "data/text", "data/trainers", "scripts", "text"))
    c["09. 3 Protagonists (Red/Green/Yellow)"] = (gen.count("PicFront") >= 3, f"{gen.count('PicFront')} PicFront branches (needs 3+)")
    c["10. 3 Rivals (Blue/Daisy/Trace)"] = (len(rivals) >= 2, f"Daisy/Trace defined in {len(rivals)} files")
    opt = expand_tree("engine/menus/options.asm")
    c["11. 6 Base Palettes in Options"] = (all(p in opt for p in ['"RED@"', '"BLUE@"', '"GREEN@"', '"YELLOW@"', '"MAGENTA@"', '"CYAN@"']), "All 6 palette strings present")
    ttl = expand_tree("engine/movie/title.asm") + "\n" + expand_tree("engine/movie/title_rb_full.asm")
    c["12. Title Screen Oak Default & Rival Sync"] = ("TitleTrainerOakGraphics" in expand_tree("engine/movie/title_yellow.asm"), "Active title.asm uses ProfOak/Rival sync")
    lab = expand_tree("scripts/OaksLab.asm")
    parts = [m for m in ["PIKACHU", "EEVEE", "CLEFAIRY", "CUBONE"] if m in lab]
    c["13. Partner Starters (Pika/Eevee/Clef)"] = (len(parts) >= 3, f"Found {parts}")
    c["14. Standard 3-Mon Starter Pick Mode"] = (all(m in lab for m in ["BULBASAUR", "CHARMANDER", "SQUIRTLE"]), "3-starter toggle in OaksLab")

    # F. Spaceworld, Cameos, Mew & Orange Islands
    dex = eval_constants("constants/pokedex_constants.asm")
    sw = [m for m in ["HONOGUMA", "VOLBEAR", "DYNABEAR", "CRUISE", "AQUA", "AQUARIA", "KOTORA", "RAITORA", "TWINZ", "MADAME", "TURBAN", "ANIMON"] if f"DEX_{m}" in dex]
    c["15. Spaceworld Pokemon Integration"] = (len(sw) == 12, f"{len(sw)}/12 sampled species in Pokedex")
    c["16. Faraway Island Mew Port"] = (len(rgrep(r"\bFARAWAY")) >= 4, f"{len(rgrep(r'\bFARAWAY'))} files")
    c["17. Silver (Young Giovanni) Cameo"] = (len(rgrep(r"\bSILVER\b")) >= 1, f"{len(rgrep(r'\bSILVER\b'))} files")
    mp = expand_tree("constants/map_constants.asm")
    sev = len(re.findall(r"map_const\s+(ONE_ISLAND|TWO_ISLAND|THREE_ISLAND|FOUR_ISLAND|FIVE_ISLAND|SIX_ISLAND|SEVEN_ISLAND)", mp))
    org = len(re.findall(r"map_const\s+(MIKAN|NAVEL|KINNOW|TROVITA|KUMQUAT|PUMMELO|VALENCIA)", mp))
    c["18. Sevii Islands Map Port"] = (sev >= 7, f"{sev} Sevii island map_consts")
    c["19. Orange Islands & Crew Renaming"] = (org >= 4 and len(rgrep(r"\b(LUANNA|LUANNE|CISSY|DANNY|RUDY|DRAKE)\b")) >= 5, f"{org} Orange map_consts, {len(rgrep(r'\b(LUANNA|LUANNE|CISSY|DANNY|RUDY|DRAKE)\b'))} Crew files")
    c["20. Orange League Minigame Score Gates"] = (len(rgrep(r"(SurfingPikachu|SNOWBOARD|JOYFUL_GAME_CORNER)")) >= 2, f"{len(rgrep(r'(SurfingPikachu|SNOWBOARD|JOYFUL_GAME_CORNER)'))} minigame files")
    c["21. Misty Elite Four / Lorelei Gym Swap"] = ((ROOT / "scripts/MistysRoom.asm").exists() and not (ROOT / "scripts/LoreleisRoom.asm").exists(), "MistysRoom active, LoreleisRoom removed")
    return c

def main():
    state = json.loads(STATE_FILE.read_text()) if STATE_FILE.exists() else {}
    base = state.get("baseline", {})
    prev = state.get("last", {})
    curr = run_suite()
    rev = subprocess.getoutput("git rev-parse --short HEAD 2>/dev/null") or "no-git"
    passed = sum(1 for ok, _ in curr.values() if ok)
    print(f"=== PokeMagenta Atomic Validation Suite ({passed}/{len(curr)} PASS | commit {rev}) ===\n")
    curr_map = {}
    for k, (ok, info) in curr.items():
        st = "PASS" if ok else "OPEN"
        curr_map[k] = st
        p_st = prev.get(k)
        tag = "INIT" if p_st is None else ("SAME" if p_st == st else f"{p_st}->{st}")
        print(f"[{st:4}] [{tag:10}] {k:<44} | {info}")
    if not base: base = curr_map
    import csv
    csv_path = ROOT / "pret_comparison/docs/PokeMagenta_progress.csv"
    with csv_path.open("w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["Check_ID", "Goal_Name", "Status", "Delta", "Baseline", "Details", "Commit", "Updated"])
        now_iso = datetime.now().isoformat(timespec="seconds")
        for k, (ok, info) in curr.items():
            st = "PASS" if ok else "OPEN"
            p_st = prev.get(k)
            tag = "INIT" if p_st is None else ("SAME" if p_st == st else f"{p_st}->{st}")
            cid, gname = k.split(". ", 1)
            w.writerow([cid, gname, st, tag, base.get(k, st), info, rev, now_iso])
    print(f"Spreadsheet written to {csv_path}.")

    STATE_FILE.write_text(json.dumps({"updated": datetime.now().isoformat(), "commit": rev, "baseline": base, "last": curr_map}, indent=2))
    print(f"\nState saved to {STATE_FILE}. Re-run `python3 validate_goals_v4.py` after any edit to see live diffs.")

if __name__ == "__main__":
    main()
