# AGENTS.md

This is the official document for instructions about this repository, for both AI agents and human contributors.

## About this repository

This is a [special GitHub repository](https://docs.github.com/en/account-and-profile/setting-up-and-managing-your-github-profile/customizing-your-profile/managing-your-profile-readme): its name matches the owner's username, so GitHub displays its `README.md` publicly on the user's profile page.

## Rules

### Language

English is the primary language of the entire repository. Write all content in English, including documentation, code, comments, and commit messages, even when the request is made in another language. The only exception is the translated CVs in `cv/`.

### Git

- Make one commit per modification, directly on `master`.
- **Never push without the owner's explicit permission.** Permission covers only the push it was given for; ask again for the next one.

### Local paths

- **Never commit paths from a local machine**, such as `/home/<user>/...`, `C:\Users\<user>\...`, or `~/Downloads`. This applies to file contents, comments, and commit messages.
- Refer to files in the repository by their path relative to its root (e.g. `cv/en.tex`). Do not mention files that exist only outside the repository.
- Check the staged changes and the commit message for local paths before every commit.

### README.md

- `README.md` is the user's public profile page, not project documentation.
- Modify it **only when explicitly requested**. Do not edit it as a side effect of another task, not even to fix typos or formatting; suggest the change instead.
- Do not add instructions, setup steps, or repository documentation to it.

### CV

- CVs live in `cv/`, one LaTeX file per language, named `cv/<tag>.tex`. The tag is the two-letter [ISO 639-1](https://en.wikipedia.org/wiki/List_of_ISO_639_language_codes) language code, optionally followed by a hyphen and the uppercase two-letter [ISO 3166-1](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) country code when the regional variant matters (e.g. `en`, `es`, `pt-BR`). Use the same tag in the `pdflang` field of the file.
- The English CV, `cv/en.tex`, is the master version. Translate only from it, never from external documents. Make content changes there first; whenever it is updated, update all the other language versions in the same change.
- Equivalence between the translations takes precedence over the number of pages. Keep the same items in all languages, and do not merge, abbreviate, or drop content, or tighten the spacing, just to save space. Adjusting the layout is welcome: choose the column splits and page breaks so that, whenever possible, no company or institution is divided between columns or pages.
- Keep the content timeless, so that it stays true without being updated as time passes. State fixed dates instead of values that depend on the current date: the year of birth instead of the age, and "experience since 2015" instead of "10 years of experience".
- Each company or institution is a subsection (`\organization`) containing one or more roles or degrees (`\position`). For work without a company, such as freelancing, leave the URL of `\organization` empty.
- Each spoken language is also a subsection (`\subsection`).
- Section content is split into two columns with the `columns` environment and `\nextcolumn`. Keep the split at the same place in all languages.
- The design is shared by all languages and lives in `cv/cv.cls`. Keep language files limited to content, and keep translatable text out of the class.

#### Generating the PDF

Install the dependencies (Debian/Ubuntu), which include the `pdflatex` engine:

```bash
sudo apt update
sudo apt install texlive-latex-base texlive-latex-recommended texlive-latex-extra texlive-fonts-recommended
```

Then build from inside `cv/`, so that LaTeX finds the shared class:

```bash
cd cv
pdflatex en.tex
pdflatex en.tex
```

This generates `cv/en.pdf`, with two columns, meant to be sent directly to people. The second run is needed to update the PDF bookmarks. For another language, replace `en` with its tag. PDF and LaTeX build files are ignored by `.gitignore`; do not commit them.

For job portals, whose parsers may read two columns out of order, build the single-column version from the same source, using the `singlecolumn` option of the class:

```bash
cd cv
pdflatex -jobname=en-single "\PassOptionsToClass{singlecolumn}{cv}\input{en.tex}"
pdflatex -jobname=en-single "\PassOptionsToClass{singlecolumn}{cv}\input{en.tex}"
```

This generates `cv/en-single.pdf`. Never create a separate `.tex` file for this version. Choose the column splits and page breaks for the two-column version; after changing them, check that the single-column version still builds.

### Links

- Check every link in the repository at least once every 6 months. For each one, confirm that it opens and still leads to the expected content.
- Keep the date and the result of the last check only in local memory (for AI agents, their persistent memory), outside the repository. Never commit them.
- If there is no local record, or if the last check is more than 6 months old, run the check.
- A site that blocks automated access is not a broken link: report it as inconclusive, to be opened manually.
- Report broken links to the owner before replacing or removing them.

### Other instructions

Any instruction, convention, or documentation about the repository itself belongs in this file.
