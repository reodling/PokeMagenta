#!/usr/bin/env python3
"""Sevii spatial converter/check (dry-run friendly).

Reports on Sevii map headers/blocks/objects and the merged-map layout.
"""
import argparse, os, re
from pathlib import Path
ROOT = Path(__file__).resolve().parent

SEVII = ["OneIsland","TwoIsland","ThreeIsland","FourIsland","FiveIsland","SixIsland","SevenIsland",
 "KindleRoad","MtEmberExterior","MtEmberInterior","BerryForest","IcefallCave","PatternBush",
 "RuinValley","SevaultCanyon","LostCave","DottedHole","RocketWarehouse","OutcastIsland","WaterLabyrinth",
 "FarawayIsland"]

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--dry-run', action='store_true')
    args = ap.parse_args()
    missing=[]; ok=[]
    for name in SEVII:
        hdr = ROOT/f'data/maps/headers/{name}.asm'
        blk = ROOT/f'maps/{name}.blk'
        obj = ROOT/f'data/maps/objects/{name}.asm'
        scr = ROOT/f'scripts/{name}.asm'
        present = hdr.exists() and blk.exists() and obj.exists() and scr.exists()
        if present: ok.append(name)
        else: missing.append((name, {'hdr':hdr.exists(),'blk':blk.exists(),'obj':obj.exists(),'scr':scr.exists()}))
    print(f'sevii spatial check: {len(ok)}/{len(SEVII)} complete (dry-run={args.dry_run})')
    for m,parts in missing:
        print('  MISSING', m, parts)
    # note merged maps
    merged = ['BondBridge','CapeBrink','FiveIsleMeadow','WaterPath']
    wired = set()
    mapsasm=(ROOT/'maps.asm').read_text()
    for m in merged:
        if f'headers/{m}.asm' in mapsasm: wired.append(m)
    print(f'merged vestigial maps wired: {len(wired)} ({wired})')
    return 0 if not missing else 1

if __name__ == '__main__':
    raise SystemExit(main())
