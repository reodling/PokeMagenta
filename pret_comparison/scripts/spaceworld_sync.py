#!/usr/bin/env python3
import sys

from pathlib import Path

SW_DIR = Path.home() / "pret_repos/pokegold-spaceworld"
REPO_ROOT = Path(__file__).resolve().parents[2]

MONS = [
    "animon", "aqua", "aquaria", "bombseeker", "cruise",
    "dynabear", "grotesque", "honoguma", "ikari", "kotora",
    "kyonpan", "madame", "norowara", "plucks", "raitora",
    "tsubomitto", "turban", "twinz", "volbear", "warwolf", "wolfman",
]

MOVE_MAP = {
    "SHADOW_BALL": "TOMBSTONER", "SPITE": "NIGHT_SHADE",
    "CURSE": "CONFUSE_RAY", "DESTINY_BOND": "NIGHT_SHADE",
    "PERISH_SONG": "SING", "NIGHTMARE": "DREAM_EATER",
    "POWDER_SNOW": "AURORA_BEAM", "ICY_WIND": "AURORA_BEAM",
    "FLAME_WHEEL": "FIRE_PUNCH", "SACRED_FIRE": "FIRE_BLAST",
    "SPARK": "THUNDERPUNCH", "ZAP_CANNON": "THUNDER",
    "MACH_PUNCH": "QUICK_ATTACK", "VITAL_THROW": "SUBMISSION",
    "CROSS_CHOP": "KARATE_CHOP", "REVERSAL": "COUNTER",
    "FAINT_ATTACK": "BITE", "PURSUIT": "BITE", "CRUNCH": "BITE",
    "BEAT_UP": "FURY_ATTACK", "THIEF": "QUICK_ATTACK",
    "FLAIL": "THRASH", "ENDURE": "BIDE", "PROTECT": "BARRIER",
    "DETECT": "AGILITY", "FORESIGHT": "KINESIS",
    "MIND_READER": "FOCUS_ENERGY", "LOCK_ON": "FOCUS_ENERGY",
    "SCARY_FACE": "LEER", "CHARM": "GROWL",
    "SWEET_KISS": "CONFUSE_RAY", "ATTRACT": "LOVELY_KISS",
    "ENCORE": "DISABLE", "PAIN_SPLIT": "SUPER_FANG",
    "SAFEGUARD": "LIGHT_SCREEN", "SWAGGER": "CONFUSE_RAY",
    "MEAN_LOOK": "GLARE", "BATON_PASS": "AGILITY",
    "RAPID_SPIN": "QUICK_ATTACK", "METAL_CLAW": "SLASH",
    "IRON_TAIL": "SLAM", "STEEL_WING": "WING_ATTACK",
    "ANCIENTPOWER": "ROCK_SLIDE", "ROCK_SMASH": "LOW_KICK",
    "MUD_SLAP": "SAND_ATTACK", "MAGNITUDE": "EARTHQUAKE",
    "BONE_RUSH": "BONEMERANG", "OUTRAGE": "THRASH",
    "TWISTER": "GUST", "DRAGONBREATH": "DRAGON_RAGE",
    "GIGA_DRAIN": "MEGA_DRAIN", "SYNTHESIS": "RECOVER",
    "MORNING_SUN": "RECOVER", "MOONLIGHT": "RECOVER",
    "SUNNY_DAY": "GROWTH", "RAIN_DANCE": "MIST",
    "SANDSTORM": "SAND_ATTACK", "FALSE_SWIPE": "SLASH",
    "FURY_CUTTER": "CUT", "MEGAHORN": "HORN_ATTACK",
    "ROLLOUT": "ROCK_THROW", "PRESENT": "METRONOME",
    "RETURN": "BODY_SLAM", "FRUSTRATION": "TAKE_DOWN",
    "HIDDEN_POWER": "TRI_ATTACK", "SNORE": "HEADBUTT",
    "SLEEP_TALK": "METRONOME", "SPIKES": "PIN_MISSILE",
    "SLUDGE_BOMB": "SLUDGE", "OCTAZOOKA": "BUBBLEBEAM",
    "WHIRLPOOL": "CLAMP", "COTTON_SPORE": "STRING_SHOT",
}

TMHMS = {
    "MEGA_PUNCH", "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "MEGA_KICK",
    "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
    "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM",
    "PAY_DAY", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE",
    "MEGA_DRAIN", "SOLARBEAM", "DRAGON_RAGE", "THUNDERBOLT", "THUNDER",
    "EARTHQUAKE", "FISSURE", "DIG", "PSYCHIC_M", "TELEPORT",
    "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME",
    "SELFDESTRUCT", "EGG_BOMB", "FIRE_BLAST", "SWIFT", "SKULL_BASH",
    "SOFTBOILED", "DREAM_EATER", "SKY_ATTACK", "REST", "THUNDER_WAVE",
    "PSYWAVE", "EXPLOSION", "ROCK_SLIDE", "TRI_ATTACK", "SUBSTITUTE",
    "CUT", "FLY", "SURF", "STRENGTH", "FLASH",
    "TOMBSTONER", "AURORA_BEAM",
}

TYPE_TMS = {
    "FIRE": ["FIRE_BLAST", "BODY_SLAM", "DOUBLE_EDGE", "DIG", "SWIFT"],
    "WATER": ["SURF", "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "AURORA_BEAM"],
    "ICE": ["AURORA_BEAM", "ICE_BEAM", "BLIZZARD", "BUBBLEBEAM"],
    "ELECTRIC": ["THUNDERBOLT", "THUNDER", "THUNDER_WAVE", "SWIFT", "FLASH"],
    "GRASS": ["MEGA_DRAIN", "SOLARBEAM", "CUT"],
    "FIGHTING": ["MEGA_PUNCH", "MEGA_KICK", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "STRENGTH"],
    "GHOST": ["TOMBSTONER", "PSYCHIC_M", "DREAM_EATER", "THUNDERBOLT", "PSYWAVE"],
    "GROUND": ["EARTHQUAKE", "FISSURE", "DIG", "ROCK_SLIDE", "TOMBSTONER"],
    "ROCK": ["ROCK_SLIDE", "EARTHQUAKE", "DIG", "SELFDESTRUCT", "EXPLOSION"],
    "PSYCHIC_TYPE": ["PSYCHIC_M", "TELEPORT", "REFLECT", "PSYWAVE", "DREAM_EATER", "FLASH"],
    "POISON": ["TOXIC", "MEGA_DRAIN", "SELFDESTRUCT", "EXPLOSION"],
    "BUG": ["MEGA_DRAIN", "SWORDS_DANCE", "CUT"],
}

OVERRIDES = {
    "plucks": {
        "catch_rate": 25, "base_exp": 210, "growth": "GROWTH_SLOW", "evos": [],
        "moves": [
            (1, "VICEGRIP"), (1, "HARDEN"), (1, "SAND_ATTACK"),
            (21, "BIND"), (25, "SEISMIC_TOSS"), (30, "GUILLOTINE"),
            (36, "DIG"), (42, "SLASH"), (48, "SWORDS_DANCE"), (54, "EARTHQUAKE"),
        ],
        "extra_tms": ["SWORDS_DANCE", "HYPER_BEAM", "CUT", "STRENGTH"],
    },
    "animon": {"extra_tms": ["BODY_SLAM", "HYPER_BEAM", "THUNDERBOLT", "ICE_BEAM", "FIRE_BLAST", "PSYCHIC_M"]},
    "grotesque": {"extra_tms": ["EXPLOSION", "SELFDESTRUCT", "MEGA_DRAIN"]},
    "ikari": {"extra_tms": ["SURF", "HYPER_BEAM", "TAKE_DOWN", "DOUBLE_EDGE"]},
    "madame": {"extra_tms": ["SWORDS_DANCE", "RAZOR_WIND", "WHIRLWIND", "FLY", "CUT"]},
    "tsubomitto": {"extra_tms": ["SWORDS_DANCE", "HYPER_BEAM", "REFLECT", "FLASH"]},
    "turban": {"extra_tms": ["SURF", "HYPER_BEAM", "REFLECT"]},
    "twinz": {"extra_tms": ["MEGA_DRAIN", "THUNDER", "PSYWAVE"]},
}

def map_move(mv):
    return MOVE_MAP.get(mv, mv if mv in TMHMS else None)

OVERRIDES.update({
    "honoguma":   {"catch_rate": 45,  "base_exp": 65},
    "volbear":    {"catch_rate": 45,  "base_exp": 142},
    "dynabear":   {"catch_rate": 45,  "base_exp": 209},
    "cruise":     {"catch_rate": 45,  "base_exp": 66},
    "aqua":       {"catch_rate": 45,  "base_exp": 143},
    "aquaria":    {"catch_rate": 45,  "base_exp": 210},
    "kotora":     {"catch_rate": 190, "base_exp": 82},
    "raitora":    {"catch_rate": 75,  "base_exp": 165},
    "norowara":   {"catch_rate": 190, "base_exp": 78},
    "kyonpan":    {"catch_rate": 75,  "base_exp": 168},
    "wolfman":    {"catch_rate": 190, "base_exp": 80},
    "warwolf":    {"catch_rate": 60,  "base_exp": 175},
    "bombseeker": {"catch_rate": 75,  "base_exp": 156},
    "madame":     {"catch_rate": 45,  "base_exp": 162},
    "animon":     {"catch_rate": 35,  "base_exp": 148},
    "tsubomitto": {"catch_rate": 45,  "base_exp": 191},
    "ikari":      {"catch_rate": 90,  "base_exp": 135},
    "grotesque":  {"catch_rate": 45,  "base_exp": 198},
    "turban":     {"catch_rate": 60,  "base_exp": 203},
    "twinz":      {"catch_rate": 120, "base_exp": 115},
})


def run_stats():
    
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

def run_evos():
    import re
    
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

if __name__ == "__main__":
    cmd = sys.argv[1] if len(sys.argv) > 1 else "all"
    if cmd in ("stats", "all"):
        run_stats()
    if cmd in ("evos", "all"):
        run_evos()
