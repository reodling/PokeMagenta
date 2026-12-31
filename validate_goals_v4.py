#!/usr/bin/env python3
"""Validate PokeColours 105-goal CSV schema and status consistency."""
import csv, json, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parent
csv_path = ROOT / 'PokeColours_progress_105_goals.csv'
rows = list(csv.DictReader(csv_path.open(encoding='utf-8')))
expected = ["Check_ID","Goal_Name","Category","Status","Current_Notes","Validation_Method"]
cols = list(rows[0].keys()) if rows else []
ids = [r['Check_ID'] for r in rows]
dup = sorted({i for i in ids if ids.count(i) > 1})
bad = sorted({r['Status'] for r in rows} - {'PASS','PENDING','OPEN','FAIL'})
ok = (cols == expected and len(rows) == 105 and not dup and not bad)
summary = {
  'ok': ok,
  'rows': len(rows),
  'columns': cols,
  'duplicate_ids': dup,
  'invalid_statuses': bad,
  'status_counts': {k: sum(1 for r in rows if r['Status']==k) for k in ['PASS','PENDING','OPEN','FAIL']},
}
print(json.dumps(summary, indent=2))
sys.exit(0 if ok else 1)
