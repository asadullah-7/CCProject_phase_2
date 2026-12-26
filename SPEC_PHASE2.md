# Compiler Construction Project Phase 2 - Specification Sheet

- **Name:** Asad Ullah
- **Roll No:** L1F23BSCS0225
- **Personalization Values:** A=9, N=4, V=2
- **Phase 2 Selectors:** D=0 (C-style decl/func), L=1 (do-while loop), T=0 (Strict typing)
- **Entry Function:** A_main_00
- **Comment Markers:** // and ##
- **Boolean Literals:** yes$, no$
- **Predefined Constants:** MAX@, PI#
- **Punctuation:** { } ( ) ; ,

## Keyword Role Table (16 Keywords)
- **Types (5):** int, real, char, string, asad$
- **Conditionals (2):** if, else
- **Loops (2):** while, do
- **Return (1):** return
- **Output (1):** print
- **Reserved (5):** phir, khatam, ucp#, as_loop, val_chk

## Operator Semantics Table
| Operator | Precedence | Associativity | Operand Types (T=0 Strict) | Result Type | Meaning |
| :--- | :---: | :---: | :--- | :--- | :--- |
| = | 1 | Right | Same type | Same type | Assignment |
| < | 2 | Non-assoc | (int,int), (real,real), (char,char) | asad$ | Less than |
| + | 3 | Left | (int,int), (real,real) | Same type | Addition |
| << | 3 | Left | (int,int) | int | Left Shift |
| * | 4 | Left | (int,int), (real,real) | Same type | Multiplication |
| @= | 5 | Right | (int,int), (real,real) | Same type | Power (a^b) |
