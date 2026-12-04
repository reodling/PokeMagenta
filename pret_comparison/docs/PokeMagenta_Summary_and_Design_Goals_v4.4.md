PokeMagenta Summary & Design Goals (v4.4 - Dec 4, 2026)
======================================================
1. Self-Updating Bidirectional Calibration (bidir_loop.py)
 - Generalizable primary-tileset 2x2 quads (q2x2) + 4-neighbor context.
 - Converged: FR->Red 94.6% (7863/8313), Red->FR 69.1% (5741/8313).
 - Roundtrip PokeMagenta Kanto parity: 90.4% (7516/8313) via pr_to_pm.
2. Automated Sevii & Bidirectional Preview Pipeline
 - sevii_batch.py updated 72 Sevii .blk files via normalized matching.
 - render_previews.py refreshed 233 previews; bidir_loop.py outputs
   predicted_kanto/ (33 pngs) and predicted_firered/ (32 pngs).
3. Next Steps
 - Smooth Red->FR 2x2 seams & refresh ground-truth previews/FireRed/.
 - Verify Sevii outdoor warps, connection offsets & collision/ledges.
 - Complete remaining OPEN goals in PokeMagenta_progress.csv.
