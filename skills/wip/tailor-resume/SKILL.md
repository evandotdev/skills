---
name: tailor-resume
description: Tailors the base LaTeX resume at cv-private/resume.tex to each target role and compiles a PDF per role into cv-private/tailored/. Use when the user runs /tailor-resume or asks to tailor a resume to a job description or role.
---

# Tailor Resume

Input: one or more target roles (company + role), each with an optional job description.

1. Read `cv-private/resume.tex`. Never edit it.
2. For each target role:
   - Find the job description. Use the one the user gave. Otherwise search the company's careers page. If none is found, ask the user.
   - Copy the base to `cv-private/tailored/<company>-<role>.tex`, kebab case (e.g. `exa-backend.tex`).
   - Edit the copy for the role: reorder and reword bullets to match the description's skills and keywords, cut the least relevant bullets, and reorder the skills section.
   - Use only facts from the base resume. Never invent experience, metrics, or skills.
   - Keep the page count of the base resume.
3. Compile each copy in `cv-private/tailored/`: `latexmk -pdf -interaction=nonstopmode -outdir=cv-private/tailored <file>.tex`. Fix compile errors before the next role. Delete aux files with `latexmk -c -outdir=cv-private/tailored <file>.tex`.

**Reply:** per role, the `.tex` and `.pdf` paths and the main changes made.
