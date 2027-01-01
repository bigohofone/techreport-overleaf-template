# Tech Report Overleaf Template

A LaTeX template for technical reports on arXiv.

## Usage
1. Upload this repository to Overleaf (or clone it locally).
2. Set the compiler to **pdfLaTeX**.
3. Edit the title block in `paper.tex` and write the content in `sections/`.

Title block commands:

| Command | Shown at |
|---|---|
| `\title{...}` | Title box |
| `\author[1,*]{...}`, `\affil[1]{...}` | Authors and affiliations ([authblk](https://ctan.org/pkg/authblk)) |
| `\correspondingauthor{...}` | First page, footnote |
| `\links{\link{<name>}{<url>} ...}` | Title box, below the abstract |
| `\logos{\logo{<height>}{<file>} ...}` | Title box, bottom right |

## Typography and colors

- Body text uses Source Serif 4; headings and authors use Source Sans 3; code and title-block URLs use Source Code Pro.
- The title is 20pt; section headings are 14pt, 12pt and 10pt. Headings use a baseline spacing of 1.25 times their font size.
- Body text, abstracts, captions, tables, footnotes and references use a baseline spacing of 1.5 times their font size. These are exact size ratios, rather than multipliers of LaTeX's default leading.
- Authors, affiliations and title-block links are 9pt with 13.5pt baseline spacing. Authors and affiliations have an additional 6pt gap.
- Table column headers use `\textsf{\bfseries ...}` for bold sans-serif text; data cells and their bold text stay serif. Wrap the contents of each header cell, including the third argument of `\multicolumn`, to keep the content portable to conference classes. Bold text elsewhere follows the sans-serif theme.
- The title is dark grey, and the title box has a translucent grey background. Links use Material Blue 700 (`#1976D2`); emphasis retains Material Indigo 700 (`#303F9F`).
- Title-block gaps are 12pt from title to authors, then 18pt from affiliations to abstract, abstract to links, and links to logos. Box padding is 18pt on every side.
- Each `\link{<name>}{<url>}` prints a bold label followed by the full monospaced URL on its own line, below the abstract.

## Files
| File | Role |
|---|---|
| `template.cls` | Theme: fonts, layout, page number, title and section style |
| `paper.tex` | Portable preamble (packages), title block, section list |
| `macro.tex` | Custom macros |
| `sections/` | Content |
| `paper.bib` | References |
| `AGENTS.md` | Rules for LLM agents editing this paper |

## Migrating to NeurIPS / ICML / ICLR
1. Download the conference template.
2. Copy `sections/`, `paper.bib` and `macro.tex`.
3. In the conference `.tex`, replace its `\usepackage` lines with the portable preamble block of `paper.tex`.
4. Rewrite the title and author block in the conference syntax.

Notes:
- `natbib` is not in the portable block because conference styles load it themselves.
- ICML ships `algorithmic`, which conflicts with `algpseudocode`; remove the `algorithmic` line.
- ICML is two-column: use `figure*` / `table*` for wide floats.
- `\correspondingauthor`, `\links`, `\logos` and `\email` exist only in this class.

## License
`template.cls` is derived from the UC Berkeley RAIL tech report template, itself based on the
Google DeepMind tech report template, and is released under
[CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).
Icons are from Google [Material Symbols](https://fonts.google.com/icons), under the
[Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0).
