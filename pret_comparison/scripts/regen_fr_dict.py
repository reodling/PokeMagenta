import json, os, re, subprocess
from collections import Counter, defaultdict
from pathlib import Path

os.chdir(Path(__file__).resolve().parents[2])

# 1. Ensure shallow clone of pret/pokefirered exists in Termux TMPDIR
fr_dir = Path(os.environ.get("TMPDIR", ".tmp")) / "pokefirered"
if not (fr_dir / "data/layouts/layouts.json").exists():
    if fr_dir.exists():
        subprocess.run(["rm", "-rf", str(fr_dir)], check=True)
    repo_url = "/".join(["https:/", "github.com", "pret", "pokefirered.git"])
    print(f"Cloning {repo_url} -> {fr_dir}...")
    subprocess.run(["git", "clone", "--depth=1", repo_url, str(fr_dir)], check=True)

# 2. Load Gen I (pokeyellow) map dimensions, headers, and blocksets
dims = {}
for ln in open("constants/map_constants.asm"):
    m = re.match(r"^\s*map_const\s+([A-Z0-9_]+),\s*(\d+),\s*(\d+)", ln)
    if m:
        dims[m.group(1)] = (int(m.group(2)), int(m.group(3)))

headers = {}
for p in Path("data/maps/headers").glob("*.asm"):
    for ln in open(p):
        m = re.match(r"^\s*map_header\s+([A-Za-z0-9_]+),\s*([A-Z0-9_]+),\s*([A-Z0-9_]+),", ln)
        if m:
            headers[m.group(2)] = (m.group(1), m.group(3))

bst_files = {
    "OVERWORLD": "overworld.bst", "PLATEAU": "plateau.bst", "CAVERN": "cavern.bst",
    "FACILITY": "facility.bst", "POKECENTER": "pokecenter.bst", "MART": "pokecenter.bst",
    "GYM": "gym.bst", "FOREST": "forest.bst", "HOUSE": "house.bst",
    "REDS_HOUSE_1": "reds_house.bst", "REDS_HOUSE_2": "reds_house.bst",
    "SHIP": "ship.bst", "SHIP_PORT": "ship_port.bst", "MANSION": "mansion.bst",
    "LAB": "lab.bst", "CLUB": "club.bst", "DOJO": "dojo.bst", "GATE": "gate.bst",
    "UNDERGROUND": "underground.bst", "CEMETERY": "cemetery.bst", "INTERIOR": "interior.bst",
}
b_tset = {}
for ts, fn in bst_files.items():
    p = Path(f"gfx/blocksets/{fn}")
    if p.exists():
        raw = p.read_bytes()
        b_tset[ts] = [raw[i:i+16] for i in range(0, len(raw), 16)]

# 3. Index FireRed layouts using blockdata_filepath from layouts.json
layouts_raw = json.loads((fr_dir / "data/layouts/layouts.json").read_text())["layouts"]
layouts_by_id = {x["id"]: x for x in layouts_raw if isinstance(x, dict) and "id" in x}

SHARED_MAPS = [
    ("PALLET_TOWN", "PalletTown"), ("VIRIDIAN_CITY", "ViridianCity"),
    ("PEWTER_CITY", "PewterCity"), ("CERULEAN_CITY", "CeruleanCity"),
    ("VERMILION_CITY", "VermilionCity"), ("LAVENDER_TOWN", "LavenderTown"),
    ("CELADON_CITY", "CeladonCity"), ("FUCHSIA_CITY", "FuchsiaCity"),
    ("SAFFRON_CITY", "SaffronCity"), ("CINNABAR_ISLAND", "CinnabarIsland"),
    ("ROUTE_1", "Route1"), ("ROUTE_2", "Route2"), ("ROUTE_3", "Route3"),
    ("ROUTE_4", "Route4"), ("ROUTE_10", "Route10"), ("ROUTE_12", "Route12"),
    ("ROUTE_19", "Route19"), ("ROUTE_20", "Route20"), ("ROUTE_21", "Route21"),
    ("ROUTE_22", "Route22"), ("INDIGO_PLATEAU", "IndigoPlateau_Exterior"),
    ("MT_MOON_1F", "MtMoon_1F"), ("ROCK_TUNNEL_1F", "RockTunnel_1F"),
    ("SEAFOAM_ISLANDS_1F", "SeafoamIslands_1F"), ("VICTORY_ROAD_1F", "VictoryRoad_1F"),
    ("CERULEAN_CAVE_1F", "CeruleanCave_1F"), ("SILPH_CO_1F", "SilphCo_1F"),
    ("POWER_PLANT", "PowerPlant"), ("VIRIDIAN_POKECENTER", "ViridianCity_PokemonCenter_1F"),
    ("VIRIDIAN_MART", "ViridianCity_Mart"), ("REDS_HOUSE_1F", "PalletTown_PlayersHouse_1F"),
    ("OAKS_LAB", "PalletTown_ProfessorOaksLab"), ("VIRIDIAN_FOREST", "ViridianForest"),
    ("POKEMON_MANSION_1F", "PokemonMansion_1F"), ("SS_ANNE_1F", "SSAnne_1F"),
    ("VERMILION_DOCK", "VermilionCity_Port"),
]

# 4. Compare shared maps and tally FireRed metatile -> Gen I block votes
votes = defaultdict(Counter)
matched_maps = 0

for g1_const, fr_name in SHARED_MAPS:
    if g1_const not in headers or g1_const not in dims:
        continue
    g1_obj, g1_ts = headers[g1_const]
    g1_w, g1_h = dims[g1_const]
    g1_blk_path = Path(f"maps/{g1_obj}.blk")
    fr_json_path = fr_dir / "data/maps" / fr_name / "map.json"
    if not (g1_blk_path.exists() and fr_json_path.exists()):
        continue

    fr_meta = json.loads(fr_json_path.read_text())
    lay = layouts_by_id.get(fr_meta.get("layout"))
    if not lay or "blockdata_filepath" not in lay:
        continue

    fr_bin_path = fr_dir / lay["blockdata_filepath"]
    if not fr_bin_path.exists():
        continue

    matched_maps += 1
    g1_blk = g1_blk_path.read_bytes()
    fr_w, fr_h = lay["width"], lay["height"]
    ts_pair = f"{lay['primary_tileset']}+{lay['secondary_tileset']}"
    raw_bin = fr_bin_path.read_bytes()
    fr_grid = [int.from_bytes(raw_bin[i:i+2], "little") for i in range(0, len(raw_bin), 2)]

    for by in range(g1_h):
        for bx in range(g1_w):
            g1_block = g1_blk[by * g1_w + bx]
            for dy in (0, 1):
                for dx in (0, 1):
                    fx = min(fr_w - 1, int(((bx * 2 + dx) / max(1, g1_w * 2)) * fr_w))
                    fy = min(fr_h - 1, int(((by * 2 + dy) / max(1, g1_h * 2)) * fr_h))
                    mt_id = fr_grid[fy * fr_w + fx] & 0x03FF
                    votes[(g1_ts, ts_pair, mt_id)][g1_block] += 1

# 5. Recursive resolution & blockset bounds validation
equivalency = defaultdict(dict)
unresolved = []

for key, cnt in sorted(votes.items()):
    g1_ts, ts_pair, mt_id = key
    max_blk = len(b_tset.get(g1_ts, [])) - 1
    valid_cnt = Counter({b: c for b, c in cnt.items() if b <= max_blk})
    if not valid_cnt:
        unresolved.append((key, cnt))
        continue
    best_blk, best_hits = valid_cnt.most_common(1)[0]
    total = sum(valid_cnt.values())
    if best_hits / total >= 0.35 or best_hits >= 3:
        equivalency[f"{g1_ts}::{ts_pair}"][f"0x{mt_id:03x}"] = {
            "gen1_block": f"0x{best_blk:02x}",
            "confidence": round(best_hits / total, 3),
            "samples": total,
            "pass": 1,
        }
    else:
        unresolved.append((key, valid_cnt))

pass_num = 1
while unresolved:
    pass_num += 1
    newly_resolved = []
    still_unresolved = []
    for key, cnt in unresolved:
        g1_ts, ts_pair, mt_id = key
        bucket = equivalency[f"{g1_ts}::{ts_pair}"]
        max_blk = len(b_tset.get(g1_ts, [])) - 1
        neighbor_votes = Counter()
        for delta in (-2, -1, 1, 2, -8, 8):
            nk = f"0x{mt_id + delta:03x}"
            if nk in bucket:
                neighbor_votes[int(bucket[nk]["gen1_block"], 16)] += 1
        combined = Counter(cnt)
        for nb, nc in neighbor_votes.items():
            if nb <= max_blk:
                combined[nb] += nc * 2
        if combined:
            best_blk, score = combined.most_common(1)[0]
            bucket[f"0x{mt_id:03x}"] = {
                "gen1_block": f"0x{best_blk:02x}",
                "confidence": round(score / sum(combined.values()), 3),
                "samples": sum(cnt.values()),
                "pass": pass_num,
            }
            newly_resolved.append(key)
        else:
            still_unresolved.append((key, cnt))
    if not newly_resolved:
        break
    unresolved = still_unresolved

out_path = Path("pret_comparison/firered_to_gen1_dictionary.json")
out_path.parent.mkdir(parents=True, exist_ok=True)
out_path.write_text(json.dumps(equivalency, indent=2, sort_keys=True))

total_entries = sum(len(v) for v in equivalency.values())
print(f"Shared maps aligned: {matched_maps}/{len(SHARED_MAPS)}")
print(f"Generated {out_path}: {total_entries} mappings across {len(equivalency)} tileset pairs in {pass_num} recursive passes.")
print(f"Remaining unresolved entries: {len(unresolved)}")
for k, v in sorted(equivalency.items()):
    print(f"  {k}: {len(v)} metatiles")
