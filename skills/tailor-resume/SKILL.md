---
name: tailor-resume
description: Tailors a base LaTeX resume in ~/personal/cv-private/ (evan-tan-resume-sg.tex or evan-tan-resume-au.tex, picked by the role's location) to each target role, compiles a PDF per role into ~/personal/cv-private/tailored/, and keeps the website's resume PDF in sync with the base. Use when the user runs /tailor-resume or asks to tailor a resume to a job description or role.
---

# Tailor Resume

Input: one or more target roles (company + role), each with an optional job description.

`CV` is `~/personal/cv-private/`, unless the user names another folder. The Base Resumes are `CV/evan-tan-resume-sg.tex` (Singapore) and `CV/evan-tan-resume-au.tex` (Australia). If a needed Base Resume is missing, stop and ask for the path.

1. **Base.** Per target role, pick the Base Resume by the role's location: Singapore → `sg`, Australia → `au`. Remote or unclear: ask. Read it. Never edit it.
2. **Sync the website.** Compile each Base Resume used: `latexmk -pdf -interaction=nonstopmode -outdir=CV CV/evan-tan-resume-<sg|au>.tex`. Note its page count with `pdfinfo`. Only the SG base syncs: compare `CV/evan-tan-resume-sg.pdf` with `~/personal/website/public/evan-tan-resume.pdf` (`cmp`). If they differ, copy the base PDF over the website copy. Do not commit in the website repo.
3. **Per target role:**
   - **Job description.** Use the one the user gave. Otherwise fetch it:
     - Ashby boards (`jobs.ashbyhq.com/<board>`): `GET https://api.ashbyhq.com/posting-api/job-board/<board>?includeCompensation=true`. It is public and needs no auth. It returns every job on the board, so filter by job id or title. Use `descriptionPlain`.
     - Other boards: open the company's careers page with `/browser`.
     - Not found: ask the user.
   - **Copy.** Copy the picked base to `CV/tailored/evan-tan-resume-<company>-<target-position>.tex`, kebab case (e.g. `evan-tan-resume-exa-backend.tex`). If that file exists, ask whether to overwrite it or keep both.
   - **Tailor.** Reorder and reword bullets to match the description's skills and keywords. Cut the least relevant bullets. Reorder the skills section.
   - **Facts only.** Use only facts from the base resume. Never invent experience, metrics, or skills. Mirroring the description's term for a skill the base already shows is fine. Upgrading a claim (for example "built X" to "led X") is invention.
   - **Compile.** `latexmk -pdf -interaction=nonstopmode -outdir=CV/tailored <file>.tex`. On a compile error, fix it and recompile. After 2 failed fixes, stop and report the log error.
   - **Page count.** Check with `pdfinfo <file>.pdf | grep Pages`. If it exceeds the picked base, cut the least relevant bullets and recompile.
   - **Clean.** `latexmk -c -outdir=CV/tailored <file>.tex`.

**Reply:** whether the website PDF was updated; per role, the `.tex` and `.pdf` paths, bullets reordered or cut, keywords mirrored, skills reordered, and description keywords the base could not cover.
