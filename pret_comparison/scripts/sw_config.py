from pathlib import Path

SW_DIR = Path.home() / "pokegold-spaceworld"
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
