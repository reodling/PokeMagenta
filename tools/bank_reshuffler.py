import re, sys, shutil

PIN_RE = re.compile(r"^(bank\d+|Pics|Tilesets|Map Headers|Sound|Music|SFX|Audio|Home|Surfing)")
MIN_SLACK = 512

def parse_map(path):
    banks, cur = {}, None
    for line in open(path):
        if m := re.match(r"^ROMX bank #(\d+):", line):
            cur = int(m.group(1))
            banks[cur] = {"sections": [], "empty": 0}
        elif re.match(r"^(ROM0|VRAM|SRAM|WRAM|OAM|HRAM)", line):
            cur = None
        elif cur and (m := re.search(r'SECTION:.*\(\$([0-9a-fA-F]+) bytes\) \["([^"]+)"\]', line)):
            banks[cur]["sections"].append((m.group(2), int(m.group(1), 16)))
        elif cur and (m := re.search(r"TOTAL EMPTY: \$([0-9a-fA-F]+) bytes", line)):
            banks[cur]["empty"] = int(m.group(1), 16)
    return banks

banks = parse_map("pokemagenta.map")
moves = []
for b in sorted(banks):
    info = banks[b]
    if info["empty"] >= MIN_SLACK or len(info["sections"]) <= 1:
        continue
    for sec, sz in reversed(info["sections"][1:]):
        if PIN_RE.match(sec) or sz == 0:
            continue
        for dst in range(0x40, max(banks) + 1):
            if banks.get(dst, {}).get("empty", 0) - sz >= 1024:
                moves.append((b, dst, sec, sz))
                banks[b]["empty"] += sz
                banks[dst]["empty"] -= sz
                break

for src, dst, sec, sz in moves:
    print(f"Move '{sec}' ({sz}B): ROMX ${src:02X} -> ROMX ${dst:02X}")

if "--apply" in sys.argv and moves:
    shutil.copyfile("layout.link", "layout.link.bak")
    lines = open("layout.link").readlines()
    for src, dst, sec, _ in moves:
        lines = [l for l in lines if f'"{sec}"' not in l]
        hdr = f"ROMX ${dst:x}\n"
        for i, l in enumerate(lines):
            if l.strip().lower() == hdr.strip().lower():
                lines.insert(i + 1, f'\t"{sec}"\n')
                break
    open("layout.link", "w").writelines(lines)
    print("Updated layout.link (backup saved to layout.link.bak)")
