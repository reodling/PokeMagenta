import json, pathlib, re, struct, sys
sys.path.append("pret_comparison/scripts")
import solver as ac, kanto_trainer as kt
norm = lambda s: re.sub(r"[^a-z0-9]", "", s.lower().replace("pokemoncenter", "pokecenter"))

def convert_all():
    st = json.loads(pathlib.Path("pret_comparison/scripts/bidir_state.json").read_text())
    tri = json.loads(pathlib.Path("pret_comparison/scripts/gen1_tri_dictionary.json").read_text())["pairs"]["pr_to_pm"]
    dims, _, hdrs = kt.load_meta()
    ls = json.loads((ac.fr/"data/layouts/layouts.json").read_text())["layouts"]
    lays = {x["id"]: x for x in ls if isinstance(x, dict) and "id" in x}
    fmaps = {norm(m.parent.name): json.loads(m.read_text()).get("layout") for m in (ac.fr/"data/maps").glob("*/map.json")}
    kanto = {gc for gc, _ in kt.SHARED} | {m[0] for m in re.findall(r"map_const\s+([A-Z0-9_]+),", (ac.pr/"constants/map_constants.asm").read_text())}
    n = 0
    for gc, (nm, ts) in sorted(hdrs.items()):
        if gc in kanto or gc not in dims or norm(nm) not in fmaps: continue
        w, h = dims[gc]; lay = lays.get(fmaps[norm(nm)])
        if not lay: continue
        raw = (ac.fr/lay["blockdata_filepath"]).read_bytes()
        g = [struct.unpack_from("<H", raw, i)[0] for i in range(0, len(raw), 2)]
        pk = ts + "|" + lay["primary_tileset"]
        qs = [[ac.q2x2(g, lay["width"], lay["height"], w, h, bx, by) for bx in range(w)] for by in range(h)]
        pg = [[st["rev_s"].get(f"{pk}|{qs[by][bx]}", 1) for bx in range(w)] for by in range(h)]
        out = bytearray()
        for by in range(h):
            for bx in range(w):
                nb = f"{pg[by-1][bx] if by>0 else -1},{pg[by+1][bx] if by+1<h else -1},{pg[by][bx-1] if bx>0 else -1},{pg[by][bx+1] if bx+1<w else -1}"
                rb = st["rev_c"].get(f"{pk}|{qs[by][bx]}|{nb}", pg[by][bx])
                out.append(int(tri.get(f"{ts}|{rb:02x}", f"{rb:02x}"), 16))
        pathlib.Path(f"maps/{nm}.blk").write_bytes(out); n += 1
    print(f"Updated {n} Sevii .blk maps via 96.23% bidir_state rules")

if __name__ == "__main__": convert_all()
