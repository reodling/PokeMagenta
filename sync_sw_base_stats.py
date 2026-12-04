from sw_config import MONS, OVERRIDES, REPO_ROOT, SW_DIR, TMHMS, TYPE_TMS, map_move

def parse_sw_bs(mon):
    p = SW_DIR / "data" / "pokemon" / "base_stats" / f"{mon}.asm"
    if not p.exists():
        return {}
    nums, tms, growth, in_tm = [], [], "GROWTH_MEDIUM_SLOW", False
    for raw in p.read_text().splitlines():
        s = raw.split(";")[0].strip()
        if not s:
            continue
        if s.startswith("db "):
            for x in [v.strip() for v in s[3:].split(",")]:
                if x.startswith("GROWTH_"):
                    growth = x
                elif x.isdigit():
                    nums.append(int(x))
        elif s.startswith("tmhm"):
            in_tm = True
            tms.extend([v.strip().rstrip("\\").strip() for v in s[4:].split(",") if v.strip().rstrip("\\").strip()])
        elif in_tm:
            toks = [v.strip().rstrip("\\").strip() for v in s.split(",") if v.strip().rstrip("\\").strip()]
            if toks:
                tms.extend(toks)
            else:
                in_tm = False
    return {
        "catch_rate": nums[6] if len(nums) > 6 else 45,
        "base_exp": nums[7] if len(nums) > 7 else 150,
        "growth": growth, "tmhm": tms,
    }

def parse_lvl1(mon):
    p = SW_DIR / "data" / "pokemon" / "evos_attacks.asm"
    if not p.exists():
        return []
    out, active, in_m = [], False, False
    for raw in p.read_text().splitlines():
        s = raw.split(";")[0].strip()
        if s.lower() == f"{mon}evosattacks:":
            active, in_m = True, False
            continue
        if active:
            if s.startswith("db 0"):
                if not in_m:
                    in_m = True
                else:
                    break
            elif in_m and s.startswith("db "):
                parts = [v.strip() for v in s[3:].split(",")]
                if len(parts) >= 2 and parts[0] == "1":
                    mv = map_move(parts[1])
                    if mv and mv not in out:
                        out.append(mv)
    return out

def update_bs(mon):
    p = REPO_ROOT / "data" / "pokemon" / "base_stats" / f"{mon}.asm"
    if not p.exists():
        return
    lines = p.read_text().splitlines()
    dex = next((l for l in lines if "DEX_" in l), f"\tdb DEX_{mon.upper()} ; pokedex id")
    stats = lines[2] if len(lines) > 2 else "\tdb 60, 60, 60, 60, 60"
    tline = next((l for l in lines if "; type" in l), "\tdb NORMAL, NORMAL ; type")
    types = [t.strip() for t in tline.split(";")[0].replace("db", "").split(",")]

    sw, ov = parse_sw_bs(mon), OVERRIDES.get(mon, {})
    cr = ov.get("catch_rate", sw.get("catch_rate", 45))
    exp = ov.get("base_exp", sw.get("base_exp", 150))
    gr = ov.get("growth", sw.get("growth", "GROWTH_MEDIUM_SLOW"))

    l1 = [m for lvl, m in ov.get("moves", []) if lvl == 1] or parse_lvl1(mon) or ["TACKLE", "GROWL"]
    l1 = (l1 + ["NO_MOVE"] * 4)[:4]

    tms = []
    for raw_m in sw.get("tmhm", []) + [m for t in types for m in TYPE_TMS.get(t, [])] + ov.get("extra_tms", []):
        m = map_move(raw_m)
        if m in TMHMS and m not in tms:
            tms.append(m)
    for m in ["TOXIC", "DOUBLE_TEAM", "BIDE", "REST", "SUBSTITUTE"]:
        if m not in tms:
            tms.append(m)

    tm_lines = ["\ttmhm " + ", ".join(tms)]
    cap = mon.capitalize()
    p.write_text("\n".join([
        dex, "", stats, "\t; hp  atk  def  spd  spc", "", tline,
        f"\tdb {cr} ; catch rate", f"\tdb {exp} ; base exp", "",
        f'\tINCBIN "gfx/pokemon/front/{mon}.pic", 0, 1 ; sprite dimensions',
        f"\tdw {cap}PicFront, {cap}PicBack", "",
        f"\tdb {', '.join(l1)} ; level 1 learnset", f"\tdb {gr} ; growth rate", "",
        "\t; tm/hm learnset", *tm_lines, "\t; end", "", "\tdb 0 ; padding", "",
    ]))
    print(f"[OK] {mon}: cr={cr}, exp={exp}, TMs={len(tms)}")

for m in MONS:
    update_bs(m)
