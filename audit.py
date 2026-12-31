#!/usr/bin/env python3
"""Unified PokeColours audit CLI.

Wraps the detailed check suite in tools/audit_goals.py and adds CSV/goal
reporting by category (goal 092, goal 105).
"""
import argparse
import collections
import csv
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / "tools"))
import audit_goals as core  # noqa: E402


def load_csv():
    with (ROOT / core.CSV_NAME).open(encoding="utf-8") as f:
        return list(csv.DictReader(f))


def report_by_category(rows):
    by_cat = collections.defaultdict(collections.Counter)
    for r in rows:
        by_cat[r["Category"]][r["Status"]] += 1
    lines = [f"Progress by category ({len(rows)} goals):"]
    for cat in sorted(by_cat):
        c = by_cat[cat]
        lines.append(f"  {cat:22s} total={sum(c.values()):3d} "
                     f"PASS={c['PASS']:2d} PENDING={c['PENDING']:2d} OPEN={c['OPEN']:2d} "
                     f"FAIL={c['FAIL']:2d}")
    totals = collections.Counter(r["Status"] for r in rows)
    lines.append(f"  {'TOTAL':22s} total={len(rows):3d} "
                 f"PASS={totals['PASS']:2d} PENDING={totals['PENDING']:2d} "
                 f"OPEN={totals['OPEN']:2d} FAIL={totals['FAIL']:2d}")
    return lines


def run(selected=None, clean_build=False):
    results = []
    for check_id, goals, title, fn in core.CHECKS:
        if selected and check_id not in selected:
            continue
        if check_id == "T17" and not clean_build and "--clean-build" not in sys.argv:
            status, evidence = "SKIP", ["not run without --clean-build"]
        else:
            try:
                status, evidence = fn()
            except Exception as exc:  # report failure cleanly, never crash
                status = "FAIL"
                evidence = [f"UNHANDLED EXCEPTION: {type(exc).__name__}: {exc}"]
        results.append({"test_id": check_id, "goals": goals, "title": title,
                        "status": status, "evidence": evidence})
    return results


def format_report(results):
    lines = ["=== PokeColours Unified Audit ===", ""]
    for r in results:
        lines.append(f"--- [{r['status']}] {r['test_id']} (goals {', '.join(r['goals'])}) {r['title']}")
        lines.extend("  " + l for l in r["evidence"])
        lines.append("")
    counts = collections.Counter(r["status"] for r in results)
    lines.append(f"Checks: {len(results)} | " + ", ".join(f"{k}={v}" for k, v in sorted(counts.items())))
    return "\n".join(lines) + "\n"


def run_sevii_tiles():
    # Validate that every .blk byte is a valid block index for the map's tileset blockset.
    map_consts = {}
    for line in (ROOT/'constants/map_constants.asm').read_text().splitlines():
        m = re.match(r'\s*map_const\s+(\w+),\s+(\d+),\s+(\d+)', line)
        if m: map_consts[m.group(1).upper()] = (int(m.group(2)), int(m.group(3)))
    # blockset sizes
    bst_sizes = {}
    for p in (ROOT/'gfx/blocksets').glob('*.bst'):
        bst_sizes[p.stem] = p.stat().st_size // 16  # 4x4 tiles * 1 byte each
    # map -> tileset mapping from headers
    bad=[]; checked=0
    for hdr in sorted((ROOT/'data/maps/headers').glob('*.asm')):
        name=hdr.stem
        txt=hdr.read_text()
        m=re.search(r'map_header\s+\w+,\s+(\w+),\s+(\w+)', txt)
        if not m: continue
        const, tileset = m.group(1).upper(), m.group(2).lower()
        # map const dims
        dims = map_consts.get(const)
        blk_path = ROOT/'maps'/f'{name}.blk'
        if not dims or not blk_path.exists(): continue
        w,h=dims
        data=blk_path.read_bytes()
        checked+=1
        # tileset bst name
        bst_name = tileset.lower()
        # try to find bst
        size = bst_sizes.get(bst_name)
        if size is None:
            # some names differ
            for k in bst_sizes:
                if k.lower()==bst_name: size=bst_sizes[k]; break
        if size is None:
            # no blockset found; skip but note
            continue
        for i,b in enumerate(data[:w*h]):
            if b >= size:
                bad.append(f'{name}: block ${b:02X} at offset {i} >= blockset {bst_name} size {size}')
                if len(bad)>20: break
        if len(bad)>20: bad.append('...'); break
    return checked, bad


def run_sevii_blocks():
    map_consts = {}
    for line in (ROOT/'constants/map_constants.asm').read_text().splitlines():
        m = re.match(r'\s*map_const\s+(\w+),\s+(\d+),\s+(\d+)', line)
        if m: map_consts[m.group(1).upper()] = (int(m.group(2)), int(m.group(3)))
    bad=[]; checked=0
    for hdr in sorted((ROOT/'data/maps/headers').glob('*.asm')):
        name=hdr.stem
        txt=hdr.read_text()
        m=re.search(r'map_header\s+\w+,\s+(\w+),', txt)
        if not m: continue
        const=m.group(1).upper()
        dims=map_consts.get(const)
        blk=ROOT/'maps'/f'{name}.blk'
        if not dims or not blk.exists(): continue
        w,h=dims
        data=blk.read_bytes()
        checked+=1
        expected=w*h
        if len(data) != expected:
            bad.append(f'{name}: size {len(data)} != {w}x{h}={expected}')
    return checked, bad


def main():
    ap = argparse.ArgumentParser(description="Unified PokeColours audit CLI")
    ap.add_argument("--all", action="store_true", help="run all checks (default)")
    ap.add_argument("--list", action="store_true", help="list available checks")
    ap.add_argument("--check", help="comma-separated check IDs, e.g. T07,T08")
    ap.add_argument("--category", help="run checks covering goals in this CSV category")
    ap.add_argument("--goals", action="store_true", help="report CSV progress by category")
    ap.add_argument("--clean-build", action="store_true", help="include clean RGBDS rebuild")
    ap.add_argument("--csv", action="store_true", help="validate goal CSV schema and print category summary")
    ap.add_argument("--json", nargs="?", const="-", help="emit JSON results (path or '-')")
    ap.add_argument("--out", nargs="?", const="-", help="write text report (path or '-')")
    ap.add_argument('command', nargs='?', help='subcommand: sevii-tiles | sevii-blocks')
    args = ap.parse_args()

    if args.command == 'sevii-tiles':
        checked,bad = run_sevii_tiles()
        print(f'sevii-tiles: checked={checked} invalid={len(bad)}')
        for b in bad[:50]: print('  '+b)
        return 1 if bad else 0
    if args.command == 'sevii-blocks':
        checked,bad = run_sevii_blocks()
        print(f'sevii-blocks: checked={checked} mismatches={len(bad)}')
        for b in bad[:50]: print('  '+b)
        return 1 if bad else 0

    rows = load_csv()
    if args.list:
        for check_id, goals, title, _ in core.CHECKS:
            print(f"{check_id}  goals={','.join(goals):35s} {title}")
        return 0

    selected = None
    if args.check:
        selected = {x.strip().upper() for x in args.check.split(",") if x.strip()}
    elif args.category:
        goal_ids = {r["Check_ID"] for r in rows if r["Category"].lower() == args.category.lower()}
        selected = {cid for cid, goals, _, _ in core.CHECKS if any(g in goal_ids for g in goals)}
        if not selected:
            print(f"No checks mapped to category '{args.category}'", file=sys.stderr)
            return 2

    expected_cols = ["Check_ID", "Goal_Name", "Category", "Status", "Current_Notes", "Validation_Method"]
    cols = list(rows[0].keys()) if rows else []
    ids = [r["Check_ID"] for r in rows]
    dup_ids = sorted(k for k, n in collections.Counter(ids).items() if n > 1)
    bad_status = sorted({r["Status"] for r in rows} - {"PASS", "PENDING", "OPEN", "FAIL"})
    csv_errs = []
    if cols != expected_cols:
        csv_errs.append(f"columns {cols} != {expected_cols}")
    if len(rows) != 105:
        csv_errs.append(f"row count {len(rows)} != 105")
    if dup_ids:
        csv_errs.append(f"duplicate Check_IDs: {dup_ids}")
    if bad_status:
        csv_errs.append(f"invalid statuses: {bad_status}")
    if args.csv:
        print("CSV schema: " + ("PASS" if not csv_errs else "FAIL") +
              f" ({len(rows)} rows, {len(cols)} columns, {len(dup_ids)} duplicate IDs, {len(bad_status)} invalid statuses)")
        for e in csv_errs:
            print("  ERROR: " + e)
        print("\n".join(report_by_category(rows)))
        return 0 if not csv_errs and not any(r["Status"] == "FAIL" for r in rows) else 1

    results = run(selected, clean_build=args.clean_build)
    report = format_report(results)
    goal_report = "\n".join(report_by_category(rows)) + "\n"
    output = report + "\n" + goal_report
    sys.stdout.write(output)
    if args.out and args.out != "-":
        Path(args.out).write_text(output, encoding="utf-8")
    if args.json:
        payload = json.dumps({"checks": results, "csv_status": dict(collections.Counter(r["Status"] for r in rows))},
                             indent=2) + "\n"
        if args.json == "-":
            sys.stderr.write(payload)
        else:
            Path(args.json).write_text(payload, encoding="utf-8")
    return 0 if not any(r["status"] == "FAIL" for r in results) else 1


if __name__ == "__main__":
    sys.exit(main())
