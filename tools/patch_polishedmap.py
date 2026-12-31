import os, pathlib

tmp = pathlib.Path(os.environ.get("TMPDIR", "/tmp"))
c_path = tmp / "polishedmap/src/colors.cpp"
c_src = c_path.read_text()
hook = """
extern "C" void pm_load_mono_pal(const char *pal_file) {
	FILE *f = fopen(pal_file, "r");
	if (!f) return;
	char line[256];
	int idx = 0;
	const int map_idx[4] = {0, 2, 1, 3};
	while (fgets(line, sizeof(line), f) && idx < 4) {
		int r, g, b;
		if (sscanf(line, " RGB %d , %d , %d", &r, &g, &b) == 3) {
			for (int l = 0; l < NUM_PALETTE_SETS; l++) {
				uchar *dst = tileset_colors[l][(int)Palette::MONOCHROME][map_idx[idx]];
				dst[0] = RGB5C(r); dst[1] = RGB5C(g); dst[2] = RGB5C(b);
			}
			idx++;
		}
	}
	fclose(f);
}
"""
if "pm_load_mono_pal" not in c_src:
	c_path.write_text(c_src + hook)

m_path = tmp / "polishedmap/src/main-window.cpp"
m_src = m_path.read_text()
decl = 'extern "C" void pm_load_mono_pal(const char *pal_file);\n'
if "pm_load_mono_pal" not in m_src:
	m_src = decl + m_src

call = """	if (filename) {
		std::string b = fl_filename_name(filename);
		std::string ts = tileset_name ? tileset_name : "";
		const char *pal = "PAL_ROUTE.pal";
		if (ts == "CAVERN") pal = "PAL_CAVE.pal";
		else if (ts == "CEMETERY") pal = "PAL_GRAYMON.pal";
		else if (b.find("Island") != std::string::npos ||
		         b.find("NavelRock") != std::string::npos ||
		         b.find("Orange") != std::string::npos ||
		         b.find("Valencia") != std::string::npos ||
		         b.find("Mandarin") != std::string::npos ||
		         b.find("Pinkan") != std::string::npos) pal = "PAL_CITRUS.pal";
		else if (b.find("Pallet") == 0) pal = "PAL_PALLET.pal";
		else if (b.find("Viridian") == 0) pal = "PAL_VIRIDIAN.pal";
		else if (b.find("Pewter") == 0) pal = "PAL_PEWTER.pal";
		else if (b.find("Cerulean") == 0) pal = "PAL_CERULEAN.pal";
		else if (b.find("Lavender") == 0) pal = "PAL_LAVENDER.pal";
		else if (b.find("Vermilion") == 0) pal = "PAL_VERMILION.pal";
		else if (b.find("Celadon") == 0) pal = "PAL_CELADON.pal";
		else if (b.find("Fuchsia") == 0) pal = "PAL_FUCHSIA.pal";
		else if (b.find("Cinnabar") == 0) pal = "PAL_CINNABAR.pal";
		else if (b.find("Indigo") == 0) pal = "PAL_INDIGO.pal";
		else if (b.find("Saffron") == 0) pal = "PAL_SAFFRON.pal";
		std::string full = _directory + "/gfx/tilesets/palettes/" + pal;
		pm_load_mono_pal(full.c_str());
	}
	if (!read_metatile_data(tileset_name, roof_name)) { return; }"""

target = "\tif (!read_metatile_data(tileset_name, roof_name)) { return; }"
assert target in m_src, "Target hook not found"
m_path.write_text(m_src.replace(target, call, 1))
print("Patched polishedmap successfully!")
