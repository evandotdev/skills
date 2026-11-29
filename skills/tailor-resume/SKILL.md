---
name: tailor-resume
description: Tailors the Base Resume ~/personal/cv-private/evan-tan-resume-sg.tex (SG or AU phone, picked by the role's location) to each target role, compiles a PDF per role into ~/personal/cv-private/tailored/, and keeps the website's resume PDF in sync with the base. Use when the user runs /tailor-resume or asks to tailor a resume to a job description or role.
disable-model-invocation: true
---

# Tailor Resume

Input: one or more target roles (company + role), each with an optional job description.

`CV` is `~/personal/cv-private/`, unless the user names another folder. The Base Resume is `CV/evan-tan-resume-sg.tex`. It builds the SG phone by default and the AU phone when compiled with `-usepretex='\def\AU{}'` (the AU flag; see `CV/docs/adr/0001`). If missing, stop and ask for the path.

1. **Base.** Per target role, pick the country by the role's location: Singapore → SG, Australia → AU. Remote or unclear: ask. Read the Base Resume. Never edit it.
2. **Sync the website.** Compile the Base Resume per country used: SG `latexmk -xelatex -interaction=nonstopmode -outdir=CV CV/evan-tan-resume-sg.tex`; AU adds the AU flag and `-jobname=evan-tan-resume-au`. Note its page count with `pdfinfo`. Only the SG base syncs: compare `CV/evan-tan-resume-sg.pdf` with `~/personal/website/public/evan-tan-resume.pdf` (`cmp`). If they differ, copy the base PDF over the website copy. Do not commit in the website repo.
3. **Per target role:**
   - **Job description.** Use the one the user gave. Otherwise fetch it:
     - Ashby boards (`jobs.ashbyhq.com/<board>`): `GET https://api.ashbyhq.com/posting-api/job-board/<board>?includeCompensation=true`. Public, no auth. Pass `allowed_domains` `[api.ashbyhq.com, boards-api.greenhouse.io, api.lever.co]`. On empty output, read the sandbox violations block before parsing. It returns every job on the board, so filter by job id or title. Use `descriptionPlain`.
     - Other boards: open the company's careers page with `/browser`.
     - Not found: ask the user.
   - **Copy.** Copy the Base Resume to `CV/tailored/evan-tan-resume-<company>-<target-position>.tex`, kebab case (e.g. `evan-tan-resume-exa-backend.tex`). If that file exists, ask whether to overwrite it or keep both.
   - **Tailor.** Reorder and reword bullets to match the description's skills and keywords. Cut the least relevant bullets. Reorder the skills section.
   - **Facts only.** Use only facts from the base resume. Never invent experience, metrics, or skills. Mirroring the description's term for a skill the base already shows is fine. Upgrading a claim (for example "built X" to "led X") is invention.
   - **Compile.** `latexmk -xelatex -interaction=nonstopmode -outdir=CV/tailored <file>.tex`, plus the AU flag for AU roles. On a compile error, fix it and recompile. After 2 failed fixes, stop and report the log error.
   - **Page count.** Check with `pdfinfo <file>.pdf | grep Pages`. If it exceeds the Base Resume, cut the least relevant bullets and recompile.
   - **Clean.** `latexmk -c -outdir=CV/tailored <file>.tex`.

**Reply:** whether the website PDF was updated; per role, the `.tex` and `.pdf` paths, bullets reordered or cut, keywords mirrored, skills reordered, and description keywords the base could not cover.
