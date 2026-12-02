# UGent FEA PhD Dissertation Template (LaTeX / Overleaf)

[![Open in Overleaf](https://img.shields.io/badge/Open%20in-Overleaf-47A141?logo=overleaf&logoColor=white)](https://www.overleaf.com/docs?snip_uri=https://github.com/JaimeRoelandts/UGent-PhD-Dissertation-template/archive/refs/heads/main.zip) [![DOI](https://zenodo.org/badge/github/1194154055.svg)](https://doi.org/10.5281/zenodo.24737630)

A LaTeX template for PhD dissertations at **Ghent University (Universiteit Gent, UGent)**, Faculty of Engineering and Architecture (FEA). It follows the official [FEA PhD Styleguide](https://plato.ea.ugent.be/dr/docs/ea/20251105_Styleguide_FEA_PhDs_FR24092025.pdf) and provides a ready-to-use structure with the most common chapters, front matter and back matter.

> If this template saved you time, a ⭐ helps other UGent PhD students find it.

<p align="center">
  <img src="docs/cover.png" width="30%" alt="Generated cover page">
  <img src="docs/titlepage.png" width="30%" alt="Generated title page">
  <img src="docs/chapter.png" width="30%" alt="Example chapter page">
</p>

📄 [Example output (PDF)](docs/example.pdf)

## Features

- Follows the FEA UGent PhD styleguide
- Generates the **Plato cover and title pages** natively in LaTeX, or lets you use the Plato-generated PDFs instead
- Pre-structured front matter: acknowledgments, summary, samenvatting (Dutch summary), table of contents, list of figures, list of tables, list of abbreviations
- Main matter with introduction and conclusion chapters to build on
- **Bibliography with `biblatex` (IEEE style) and `biber`**, with all authors listed and DOI-only entries shown without a redundant URL
- **Glossary and abbreviations** support via `glossaries` / `glossaries-extra`
- Bilingual support (English and Dutch) via `babel`, with correct quotes through `csquotes`
- Metadata (title, Dutch title, supervisors, affiliations, examination committee, ISBN, NUR, legal deposit) set in one place in `main.tex`
- Optional printer margins and guide lines for the cover

## Getting started

1. Click **Use this template** on GitHub, or [open it directly in Overleaf](https://www.overleaf.com/docs?snip_uri=https://github.com/JaimeRoelandts/UGent-PhD-Dissertation-template/archive/refs/heads/main.zip).
2. Set the compiler to **LuaLaTeX** (Overleaf: Menu → Compiler).
3. Add the UGent font (see [Font](#font-required-for-the-cover-and-title-pages)).
4. Add the UGent and Faculty logos (see [Logos](#logos-required-for-the-cover-and-title-pages)).
5. Edit the metadata in `main.tex`: title, author, supervisors, committee and so on.
6. Write your chapters in `Chapters/` and add references to `Misc/bibliography.bib`.
7. Compile.

## Configuration

Most settings are in the preamble of `main.tex`, under *Book Metadata*:

| Setting | Command |
|---|---|
| Title (English / Dutch) | `\title{...}`, `\dutchtitle{...}` |
| Author | `\author{...}` |
| Degree, month, year | `\degree{...}`, `\pubMonth{...}`, `\pubYear{...}` |
| University, faculty, department | `\university{...}`, `\faculty{...}`, `\department{...}` |
| Supervisors and affiliations | `\affiliation{key}{...}`, `\supervisor[keys]{...}`, `\supervisorLabel{...}` |
| Examination committee | `\committeechair{...}`, `\committeemembers{...}`, `\committeesupervisors{...}` |
| ISBN, NUR, legal deposit | `\setisbn{...}`, `\setnur{...}`, `\setlegaldepot{...}` |
| Cover background image | `\coverAbstractImage{...}` |
| Text on the back of the cover | `\coverBackText{...}` |
| Plato PDFs instead of native pages | `\coverpdf{...}`, `\titlepagespdf{...}` |
| Faculty icon and UGent logo | `\setFacultyLogo{...}`, `\setUGentLogo{...}` |
| Corporate font | `\setUGentFont{...}` |

### Class options

Options are passed to `\documentclass[...]{ugent-thesis}`. All of them are enabled by default; prefix an option with `no` to disable it (for example `nocover`).

| Option | Effect |
|---|---|
| `cover` | Generate the cover |
| `titlepages` | Generate the title pages |
| `outerpages` | Master switch for the generated cover and title pages |
| `coverPrinterMargins` | Add printer margins around the cover |
| `coverGuideLines` | Draw guide lines on the cover |

Unknown options are passed on to the `book` class.

### Logo file names

By default the template looks for the files listed under [Logos](#logos-required-for-the-cover-and-title-pages). If yours have different names or locations, set them in `main.tex`:

```latex
\setFacultyLogo{ugent-thesis/Figures/my_faculty_icon.eps}
\setUGentLogo{ugent-thesis/Figures/my_logo.eps}
```

The defaults live in `ugent-thesis/ugent-thesis-brand.sty`, and the class itself in `ugent-thesis/ugent-thesis.cls`.

## Logos (required for the cover and title pages)

For legal reasons, the UGent logo and faculty icon are not included in this repository. Download them from the [UGent styleguide](https://styleguide.ugent.be/basic-principles/logos-and-faculty-icons.html) and place these two files in `ugent-thesis/Figures/`:

- `icon_UGent_EA_EN_CMYK_color.eps`, inside the [Faculty of Engineering and Architecture (EA) zip](https://styleguide.ugent.be/files/uploads/Faculteit%20Ingenieurswetenschappen%20en%20Architectuur%20(EA).zip)
- `logo_UGent_EN_CMYK_color.eps`, inside the [UGent logo (EN) zip](https://styleguide.ugent.be/files/uploads/logo_UGent_EN.zip)

The file names must match exactly, or set your own with `\setFacultyLogo{...}` and `\setUGentLogo{...}` (see [Configuration](#configuration)). If the links above no longer work, use the styleguide page.

## Font (required for the cover and title pages)

For legal reasons, the **UGent Panno Text** font is not included. If you have access to the UGent intranet, download it from the [corporate design page](https://ugentbe.sharepoint.com/sites/intranet-communicatie/SitePages/en/corporate-design.aspx), then:

1. Extract the zip and put the `truetype` folder inside `Fonts/`, so you get `Fonts/truetype/*.ttf`.
2. In `main.tex`, uncomment the font block under *Font Setup*.
3. The `ugent-thesis` class applies the font to the generated cover and title pages.

## Using the Plato-generated cover and title pages

If you prefer the PDFs generated by Plato, upload them to the `Plato/` folder and uncomment these lines in `main.tex`:

```latex
\coverpdf{Plato/plato_cover.pdf}
\titlepagespdf{Plato/plato_title_pages.pdf}
```

## Cover background

Refer to the styleguide for the exact dimensions and design requirements of the cover background image. There are additional stylistic rules that must be followed for approval by the Rectorate.

## Compile time on Overleaf

A full dissertation with `biber`, glossaries and a cover image needs several compilation passes. On the free Overleaf plan this can exceed the compile time limit. If you hit a timeout:

- Use a lower-resolution cover image while writing, and the final one only at the end
- Use `\includeonly{...}` to compile one chapter at a time
- Comment out the cover, glossary or bibliography while drafting
- Click **Recompile from scratch** if the cache gets stuck

## Optional: `ieee.bbx` workaround

The template uses `biblatex` with `style=ieee`, which is included in standard TeX distributions and on Overleaf. On some setups (for example the UGent ELIS Overleaf instance) the installed version produces a compilation warning. If that happens, put the upstream style file in the root of the project, next to `main.tex`. LaTeX then uses the local copy instead of the installed one.

```bash
curl -O https://raw.githubusercontent.com/josephwright/biblatex-ieee/main/ieee.bbx
```

Or download it manually from [`biblatex-ieee`](https://github.com/josephwright/biblatex-ieee/blob/main/ieee.bbx) (Joseph Wright, [LPPL v1.3c](https://www.latex-project.org/lppl/)) and upload it to the project. On Overleaf, use **Upload** and select the file.

Delete the file again if you want to go back to the installed version.

## Contributing and questions

If anything is unclear or you find a bug, please [open an issue](../../issues). Pull requests are welcome.

## License

The template code is released under the [MIT License](LICENSE).
The UGent logos, the UGent Panno Text font and the official styleguide are the property of Ghent University and are **not** covered by this license.

## Disclaimer

This is an unofficial, community-maintained template and is not endorsed by Ghent University. Always check your faculty's current styleguide before submitting.
