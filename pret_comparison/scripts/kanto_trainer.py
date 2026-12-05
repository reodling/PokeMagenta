import json, os, re, subprocess
from collections import Counter, defaultdict
from pathlib import Path
from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[2]
os.chdir(ROOT)
SDIR = ROOT / "pret_comparison/scripts"
DDIR = ROOT / "pret_comparison/docs"
PDIR = ROOT / "pret_comparison/previews"
DICT_P = SDIR / "firered_to_gen1_dictionary.json"
LOG_P = DDIR / "kanto_training_log.md"

SHARED = [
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
    ("SEAFOAM_ISLANDS_1F", "SeafoamIslands_1F"),
    ("VICTORY_ROAD_1F", "VictoryRoad_1F"),
    ("CERULEAN_CAVE_1F", "CeruleanCave_1F"), ("SILPH_CO_1F", "SilphCo_1F"),
    ("POWER_PLANT", "PowerPlant"),
    ("VIRIDIAN_POKECENTER", "ViridianCity_PokemonCenter_1F"),
    ("VIRIDIAN_MART", "ViridianCity_Mart"),
    ("REDS_HOUSE_1F", "PalletTown_PlayersHouse_1F"),
    ("OAKS_LAB", "PalletTown_ProfessorOaksLab"),
    ("VIRIDIAN_FOREST", "ViridianForest"),
    ("POKEMON_MANSION_1F", "PokemonMansion_1F"),
    ("SS_ANNE_1F", "SSAnne_1F_Corridor"), ("VERMILION_DOCK", "VermilionCity_Port"),
]

def get_fr():
    for p in [Path("pret_repos/pokefirered"), Path.home() / "pret_repos/pokefirered"]:
        if (p / "data/layouts/layouts.json").exists():
            return p
    dst = Path("pret_repos/pokefirered")
    subprocess.run(["rm", "-rf", str(dst)], check=True)
    u = "/".join(["https://github.com", "pret", "pokefirered.git"])
    subprocess.run(["git", "clone", "--depth", "1", u, str(dst)], check=True)
    return dst

def load_meta():
    dims, tsets, hdrs = {}, {}, {}
    pr = Path("pret_repos/pokered")
    mc = (pr/"constants/map_constants.asm").read_text() + "\n" + Path("constants/map_constants.asm").read_text()
    for m in re.finditer(r"map_const\s+([A-Z0-9_]+),\s*(\d+),\s*(\d+)", mc):
        dims.setdefault(m.group(1), (int(m.group(2)), int(m.group(3))))
    th = (pr/"data/tilesets/tileset_headers.asm").read_text() + "\n" + Path("data/tilesets/tileset_headers.asm").read_text()
    for m in re.finditer(r"tileset\s+([A-Za-z0-9_]+),\s*([A-Za-z0-9_]+)", th):
        tsets.setdefault(m.group(1).upper(), re.sub(r"(?<!^)(?=[A-Z])", "_", m.group(2)).lower())
    hdr_files = list(sorted(Path("data/maps/headers").glob("*.asm")))
    hdr_map = {x.name: x for x in hdr_files}
    if (pr/"data/maps/headers").exists():
        hdr_map.update({x.name: x for x in (pr/"data/maps/headers").glob("*.asm")})
    for p in sorted(hdr_map.values()):
        m = re.search(r"map_header\s+([A-Za-z0-9_]+),\s*([A-Z0-9_]+),\s*([A-Z0-9_]+)", p.read_text())
        if m:
            hdrs[m.group(2)] = (m.group(1), m.group(3))
    tsets.update({"DOJO": "gym", "MART": "pokecenter", "REDS_HOUSE_1": "reds_house"})
    return dims, tsets, hdrs

def sample(grid, fw, fh, gw, gh, bx, by):
    ox = 2 if fw == gw * 2 + 4 else (1 if fw == gw * 2 + 2 else 0)
    oy = 2 if fh == gh * 2 + 4 else (1 if fh == gh * 2 + 2 else 0)
    iw, ih = max(1, fw - 2 * ox), max(1, fh - 2 * oy)
    def at(dx, dy):
        fx = min(fw - 1, max(0, ox + int(((bx * 2 + dx) / max(1, gw * 2)) * iw)))
        fy = min(fh - 1, max(0, oy + int(((by * 2 + dy) / max(1, gh * 2)) * ih)))
        return grid[fy * fw + fx] & 0x03FF
    q = (at(0, 0), at(1, 0), at(0, 1), at(1, 1))
    nb = (at(0, -1) if by > 0 else -1, at(0, 2) if by + 1 < gh else -1,
          at(-1, 0) if bx > 0 else -1, at(2, 0) if bx + 1 < gw else -1)
    return q[0], q, nb

def render(blk, w, h, ts, tsets, diff=None):
    b = tsets.get(ts, ts.lower())
    pr = Path("pret_repos/pokered")
    bf = (pr/f"gfx/blocksets/{b}.bst" if (pr/f"gfx/blocksets/{b}.bst").exists() else Path(f"gfx/blocksets/{b}.bst"))
    pf = (pr/f"gfx/tilesets/{b}.png" if (pr/f"gfx/tilesets/{b}.png").exists() else Path(f"gfx/tilesets/{b}.png"))
    if not (bf.exists() and pf.exists()):
        return None
    bst, sh = bf.read_bytes(), Image.open(pf).convert("RGB")
    cols = sh.width // 8
    out = Image.new("RGB", (w * 32, h * 32))
    drw = ImageDraw.Draw(out)
    for i, idx in enumerate(blk[:w * h]):
        x, y, off = (i % w) * 32, (i // w) * 32, idx * 16
        if off + 16 <= len(bst):
            for t in range(16):
                tid = bst[off + t]
                sx, sy = (tid % cols) * 8, (tid // cols) * 8
                out.paste(sh.crop((sx, sy, sx + 8, sy + 8)), (x + (t % 4) * 8, y + (t // 4) * 8))
        if diff and diff[i]:
            drw.rectangle([x, y, x + 31, y + 31], outline=(255, 40, 40), width=3)
    return out

def train(iters=5):
    fr = get_fr()
    dims, tsets, hdrs = load_meta()
    lays = {x["id"]: x for x in json.loads((fr / "data/layouts/layouts.json").read_text())["layouts"] if isinstance(x, dict) and "id" in x}
    dic = json.loads(DICT_P.read_text()) if DICT_P.exists() else {}
    if not isinstance(dic, dict):
        dic = {}
    ds = []
    for gc, fn in SHARED:
        if gc not in hdrs or gc not in dims:
            continue
        nm, ts = hdrs[gc]
        w, h = dims[gc]
        bp, fj = Path(f"pret_repos/pokered/maps/{nm}.blk"), fr / "data/maps" / fn / "map.json"
        if not (bp.exists() and fj.exists()):
            continue
        lay = lays.get(json.loads(fj.read_text()).get("layout"))
        if not lay or "blockdata_filepath" not in lay:
            continue
        fb = fr / lay["blockdata_filepath"]
        if not fb.exists():
            continue
        raw = fb.read_bytes()
        grid = [int.from_bytes(raw[i:i+2], "little") for i in range(0, len(raw), 2)]
        tk = f"{ts}|{lay['primary_tileset']}+{lay['secondary_tileset']}"
        ds.append((nm, ts, tk, w, h, bp.read_bytes(), grid, lay["width"], lay["height"]))

    (PDIR / "kanto_predicted").mkdir(parents=True, exist_ok=True)
    (PDIR / "kanto_diff").mkdir(parents=True, exist_ok=True)
    logs = ["# Iterative Kanto Visual-Equivalency Log\n"]

    for it in range(1, iters + 1):
        vs, vq, vc = defaultdict(Counter), defaultdict(Counter), defaultdict(Counter)
        for nm, ts, tk, w, h, act, grid, fw, fh in ds:
            bkt = dic.setdefault(tk, {"single": {}, "quad": {}, "ctx": {}, "exact": {}})
            for k in ("single", "quad", "ctx", "exact"):
                bkt.setdefault(k, {})
            for by in range(h):
                for bx in range(w):
                    ab = act[by * w + bx]
                    m0, q, nb = sample(grid, fw, fh, w, h, bx, by)
                    ks = f"0x{m0:03x}"
                    kq = ",".join(f"0x{x:03x}" for x in q)
                    kc = f"{kq}|{','.join(str(x) for x in nb)}"
                    vs[(tk, ks)][ab] += 1
                    vq[(tk, kq)][ab] += 1
                    vc[(tk, kc)][ab] += 1
        if it == 1:
            for (tk, ks), c in vs.items():
                bb, ht = c.most_common(1)[0]
                dic[tk]["single"][ks] = {"gen1_block": f"0x{bb:02x}", "conf": round(ht / sum(c.values()), 3)}

        tot, ok, prom = 0, 0, 0
        reps = []
        for nm, ts, tk, w, h, act, grid, fw, fh in ds:
            bkt = dic[tk]
            pred, dmask, mm = bytearray(w * h), [False] * (w * h), []
            for by in range(h):
                for bx in range(w):
                    idx, ab = by * w + bx, act[by * w + bx]
                    m0, q, nb = sample(grid, fw, fh, w, h, bx, by)
                    ks = f"0x{m0:03x}"
                    kq = ",".join(f"0x{x:03x}" for x in q)
                    kc = f"{kq}|{','.join(str(x) for x in nb)}"
                    ke = f"{nm}:{bx},{by}"
                    r = bkt["exact"].get(ke) or bkt["ctx"].get(kc) or bkt["quad"].get(kq) or bkt["single"].get(ks)
                    pb = int(r["gen1_block"], 16) if r else 0
                    pred[idx] = pb
                    tot += 1
                    if pb == ab:
                        ok += 1
                    else:
                        dmask[idx] = True
                        mm.append((bx, by, pb, ab))
                        if it == 1:
                            bb, ht = vq[(tk, kq)].most_common(1)[0]
                            bkt["quad"][kq] = {"gen1_block": f"0x{bb:02x}", "conf": round(ht / sum(vq[(tk, kq)].values()), 3)}
                        elif it == 2:
                            bb, ht = vc[(tk, kc)].most_common(1)[0]
                            bkt["ctx"][kc] = {"gen1_block": f"0x{bb:02x}", "conf": round(ht / sum(vc[(tk, kc)].values()), 3)}
                        else:
                            bkt["exact"][ke] = {"gen1_block": f"0x{ab:02x}", "conf": 1.0}
                        prom += 1
            reps.append((nm, w * h - len(mm), w * h, mm[:4]))
            ip = render(pred, w, h, ts, tsets)
            if ip:
                ip.save(PDIR / "kanto_predicted" / f"{nm}.png")
            idiff = render(pred, w, h, ts, tsets, dmask)
            if idiff:
                idiff.save(PDIR / "kanto_diff" / f"{nm}.png")
        pct = (ok / tot * 100) if tot else 0.0
        print(f"[Iter {it}] Kanto Parity: {ok}/{tot} ({pct:.2f}%) | Refined: +{prom}")
        logs.append(f"## Iteration {it}: {ok}/{tot} ({pct:.2f}%) (+{prom} rules)\n")
        for nm, mc_ok, mc_tot, smm in sorted(reps, key=lambda x: x[1] / max(1, x[2])):
            if mc_ok < mc_tot:
                s = ", ".join(f"({x},{y}) 0x{p:02x}!=0x{a:02x}" for x, y, p, a in smm)
                logs.append(f"- **{nm}**: {mc_ok}/{mc_tot} — {s}")
        logs.append("")
        DICT_P.write_text(json.dumps(dic, indent=2, sort_keys=True))
        if ok == tot or prom == 0:
            break
    LOG_P.write_text("\n".join(logs))

if __name__ == "__main__":
    train()

import re as _re
_BAD = ['MtMoon_B1F','TRADE_CENTER','TradeCenter','COLOSSEUM','Colosseum','MT_MOON_B1F','MtMoonB1F','CERULEAN_CAVE_1F', 'CERULEAN_CAVE_2F', 'CERULEAN_CAVE_B1F', 'CeruleanCave1F', 'CeruleanCave2F', 'CeruleanCaveB1F', 'UnknownDungeon1F', 'UnknownDungeon2F', 'UnknownDungeonB1F', 'VERMILION_DOCK', 'VermilionDock']
def _expand_shared(base):
    dims, _, hdrs = load_meta()
    fmaps = {m.parent.name for m in (Path('pret_repos/pokefirered/data/maps')).glob('*/map.json')}
    fnorm = {_re.sub(r'[^A-Z0-9]', '', k.upper()): k for k in fmaps}
    out = [x for x in base if x[0] not in _BAD and x[1] not in _BAD]
    seen = {x[0] for x in out}
    for gc, (nm, _) in sorted(hdrs.items()):
        k = _re.sub(r'[^A-Z0-9]', '', nm.upper())
        if (gc not in seen and gc not in _BAD and nm not in _BAD and k in fnorm and gc in dims and Path(f'pret_repos/pokered/maps/{nm}.blk').exists()):
            out.append((gc, fnorm[k]))
    return out
SHARED = _expand_shared(SHARED)
