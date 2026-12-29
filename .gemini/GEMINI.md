# PokeMagenta Gemini CLI Rules
- NEVER run workspace-wide SearchText across all directories.
- Only read or grep explicitly named files or single folders.
- Keep responses and diffs concise to stay under 250K TPM.
- Always test ROM assembly with `make` after `.asm` edits.
