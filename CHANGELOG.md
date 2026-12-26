# Changelog: Phase 1 -> Phase 2

- **Selectors Applied:** `D=0` (C-style declarations/functions), `L=1` (`do-while` loop), `T=0` (strict typing) for `L1F23BSCS0225`.
- **Keywords (16 total):** Reassigned roles for `real`, `string`, `asad$` (bool), and `do` while keeping `ucp#` and reserved tokens (`phir`, `khatam`, `as_loop`, `val_chk`).
- **Operators:** Kept `=`, `<`, `+`, `<<`, `@=` (power) and added `*` for expression precedence.
- **Lexer / Parser Prep:** Adding `yylval` and line-number tracking for Bison integration.
- **Test Fixes:** Cleaning up Phase 1 token/test mismatches (`==`, `<<<`) for Phase 2 suites.
