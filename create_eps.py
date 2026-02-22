#!/usr/bin/env python3
"""
Vytvoří jednoduchý testovací EPS obrázek
"""

eps_content = """%!PS-Adobe-3.0 EPSF-3.0
%%BoundingBox: 0 0 300 200
%%Title: EPS Test Image
%%Creator: Python Script
%%CreationDate: 2026-01-30

% Nastavení fontu a barvy
/Helvetica-Bold findfont 24 scalefont setfont

% Zelený obdélník na pozadí
0.8 1.0 0.8 setrgbcolor
10 10 280 180 rectfill

% Modrý rámeček
0 0 1 setrgbcolor
2 setlinewidth
10 10 280 180 rectstroke

% Červený kruh
1 0 0 setrgbcolor
150 100 40 0 360 arc
fill

% Černý text
0 0 0 setrgbcolor
80 160 moveto
(EPS Funguje!) show

% Menší text
/Helvetica findfont 12 scalefont setfont
75 50 moveto
(Test soubor - 30.1.2026) show

showpage
%%EOF
"""

# Uložení EPS souboru
with open('test.eps', 'w') as f:
    f.write(eps_content)

print("EPS soubor vytvořen: test.eps")
