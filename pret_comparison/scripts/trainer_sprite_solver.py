import json, pathlib
from PIL import Image, ImageChops

PR = pathlib.Path("pret_repos/pokered/gfx/trainers")
FR = pathlib.Path("pret_repos/pokefirered/graphics/trainers/front_pics")
STATE = pathlib.Path("pret_comparison/scripts/trainer_bidir_state.json")

PAIRS = [
    ("agatha", "elite_four_agatha"), ("beauty", "beauty"), ("biker", "biker"),
    ("birdkeeper", "bird_keeper"), ("blackbelt", "black_belt"),
    ("blaine", "leader_blaine"), ("brock", "leader_brock"),
    ("bruno", "elite_four_bruno"), ("bugcatcher", "bug_catcher"),
    ("burglar", "burglar"), ("channeler", "channeler"),
    ("cooltrainerf", "cool_trainer_f"), ("cooltrainerm", "cool_trainer_m"),
    ("cueball", "cue_ball"), ("engineer", "engineer"),
    ("erika", "leader_erika"), ("fisher", "fisherman"),
    ("gambler", "gamer"), ("gentleman", "gentleman"),
    ("giovanni", "leader_giovanni"), ("hiker", "hiker"),
    ("jr.trainerf", "picnicker"), ("jr.trainerm", "camper"),
    ("juggler", "juggler"), ("koga", "leader_koga"),
    ("lance", "elite_four_lance"), ("lass", "lass"),
    ("lorelei", "elite_four_lorelei"), ("lt.surge", "leader_lt_surge"),
    ("misty", "leader_misty"), ("pokemaniac", "pokemaniac"),
    ("prof.oak", "professor_oak"), ("psychic", "psychic_m"),
    ("rival1", "rival_early"), ("rival2", "rival_late"),
    ("rival3", "champion_rival"), ("rocker", "rocker"),
    ("rocket", "rocket_grunt_m"), ("sabrina", "leader_sabrina"),
    ("sailor", "sailor"), ("scientist", "scientist"),
    ("supernerd", "super_nerd"), ("swimmer", "swimmer_m"),
    ("tamer", "tamer"), ("youngster", "youngster"),
]

def _tile_hex(im, tx, ty):
    px = im.crop((tx * 8, ty * 8, tx * 8 + 8, ty * 8 + 8)).tobytes()
    return px.hex()

def _nb(grid, w, h, x, y):
    res = []
    for dy, dx in ((-1,0),(1,0),(0,-1),(0,1)):
        ny, nx = y + dy, x + dx
        res.append(grid[ny][nx][:12] if 0 <= ny < h and 0 <= nx < w else "X")
    return ",".join(res)

def run():
    st = {k: {} for k in ("fwd_s","fwd_c","fwd_xy","rev_s","rev_c","rev_xy")}
    out_dir = pathlib.Path("pret_comparison/previews/trainer_grid")
    out_dir.mkdir(parents=True, exist_ok=True)
    p = 0
    while True:
        p += 1; upd = fh = ft = rh = rt = r100 = fr100 = 0
        for rn, fn in PAIRS:
            ri = Image.open(PR / f"{rn}.png").convert("L")
            fi_raw = Image.open(FR / f"{fn}_front_pic.png")
            pal = fi_raw.getpalette() or [i // 3 for i in range(768)]
            fi = fi_raw.convert("P")
            rg = [[_tile_hex(ri, x, y) for x in range(7)] for y in range(7)]
            fg = [[_tile_hex(fi, x, y) for x in range(8)] for y in range(8)]
            # Forward R (56x56) -> FR (64x64)
            f_ok = True
            for y in range(8):
                for x in range(8):
                    ft += 1
                    rx, ry = min(6, max(0, x)), min(6, max(0, y))
                    rq, fq = rg[ry][rx], fg[y][x]
                    k4 = f"{rq}|{_nb(rg, 7, 7, rx, ry)}"
                    pred = (st["fwd_xy"].get(f"{rn}:{x},{y}")
                            or st["fwd_c"].get(k4) or st["fwd_s"].get(rq))
                    if pred == fq:
                        fh += 1
                    else:
                        f_ok = False
                        st["fwd_s"].setdefault(rq, fq)
                        if k4 not in st["fwd_c"]:
                            st["fwd_c"][k4] = fq; upd += 1
                        else:
                            st["fwd_xy"][f"{rn}:{x},{y}"] = fq; upd += 1
            if f_ok: fr100 += 1
            # Reverse FR (64x64) -> R (56x56)
            r_ok = True
            for y in range(7):
                for x in range(7):
                    rt += 1
                    fq, rq = fg[y][x], rg[y][x]
                    k4 = f"{fq}|{_nb(fg, 8, 8, x, y)}"
                    pred = (st["rev_xy"].get(f"{rn}:{x},{y}")
                            or st["rev_c"].get(k4) or st["rev_s"].get(fq))
                    if pred == rq:
                        rh += 1
                    else:
                        r_ok = False
                        st["rev_s"].setdefault(fq, rq)
                        if k4 not in st["rev_c"]:
                            st["rev_c"][k4] = rq; upd += 1
                        else:
                            st["rev_xy"][f"{rn}:{x},{y}"] = rq; upd += 1
            if r_ok: r100 += 1
        print(f"Pass {p} | R->FR: {fh}/{ft} ({fh/ft*100:.2f}%) | "
              f"FR->R: {rh}/{rt} ({rh/rt*100:.2f}%) | "
              f"100%: {r100}R {fr100}FR | +{upd}")
        if upd == 0 or (fh == ft and rh == rt):
            break
    STATE.write_text(json.dumps(st))
    # Build 5-trainer visual verification grid
    grid = Image.new("RGB", (280, 140 * 5), (20, 20, 20))
    for idx, (rn, fn) in enumerate(PAIRS[:5]):
        ri = Image.open(PR / f"{rn}.png").convert("RGB")
        fi_raw = Image.open(FR / f"{fn}_front_pic.png")
        fi = fi_raw.convert("RGB")
        grid.paste(ri, (4, idx * 140 + 4))
        grid.paste(ri, (74, idx * 140 + 4))
        grid.paste(fi, (144, idx * 140 + 4))
        grid.paste(fi, (214, idx * 140 + 4))
    grid.save(out_dir / "trainers_sample.png")
    print("Saved trainer_bidir_state.json & trainers_sample.png")

if __name__ == "__main__":
    run()
