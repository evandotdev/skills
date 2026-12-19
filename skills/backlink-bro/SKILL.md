---
name: backlink-bro
description: Finds up to 100 directories, launch platforms, and marketplaces that fit a product, with submission links ranked by Ahrefs Domain Rating (DR). Use when the user runs /backlink-bro or asks where to list or submit a product for backlinks.
---

# Backlink Bro

Terms: **DR** is Ahrefs Domain Rating (0-100). A **backlink** here is a site that links to the product after it is submitted or listed.

backlinks master list: [https://gist.githubusercontent.com/evandotdev/bf7ed1b9c76ea6d9929d98f85ef4cfa0/raw](https://gist.githubusercontent.com/evandotdev/bf7ed1b9c76ea6d9929d98f85ef4cfa0/raw)

Goal: To get user's product as many backlinks on high authority sites as possible.

1. Ask with the question tool for the product (name or URL), its use case, and its category (e.g. tools, SaaS, AI tools, health & wellness, local business).If you're not sure, make an educated guess and put "(inferred)" label before the category.
2. If the user is unsure of any field, infer it from what they gave (product name, domain words, earlier conversation) and state the reasoning in one line per field. 
3. Check the backlinks master list. On a fetch failure, stop and report the error; do not substitute another source.
4. Drop rows that do not fit the product: e.g. a local business listing for software, a niche directory for another category (e.g. AI-only for a non-AI product), Keep rows that fit any software product.



**Reply:** a table `product | use case | category` with any inferred reasoning, then a numbered table `# | Domain | Submission URL | DR` of the 100 picks, then a count of dropped rows by reason.