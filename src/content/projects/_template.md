---
title: "Project name"
description: "One or two sentences for search results and social cards. This has to stand on its own, with no surrounding page."
summary: "The line shown on the /projects/ index, read next to the other projects. Optional — falls back to description."
pubDatetime: 2026-01-01T09:00:00Z
modDatetime:
status: "In progress"
repo: "https://github.com/levimbraga/project-name"
url:
tech:
  - TypeScript
  - PostgreSQL
featured: false
draft: true
# The visual on the /projects/ index, shown at 16:10. An image goes through
# astro:assets; a video needs <src>.webm, <src>.mp4 and a <src>.webp poster in
# public/ (fit: contain keeps the whole frame instead of filling it).
cover:
  kind: image
  src: "@/assets/images/covers/project-name.png"
  alt: "What the picture shows, for someone who cannot see it."
---

Files starting with `_` are ignored by the content loader, so this template is
never built and never published. Copy it, drop the underscore, and edit.

The page title is rendered from `title` as the `<h1>`, so start the body at
`##` — do not repeat the project name as a heading. Status, stack and the
repository link all come from the frontmatter and render above the content;
writing them into the prose as well would mean maintaining them twice.

## What it does

Lead with the thing itself, in plain terms, before any architecture.

## The interesting decision

The part worth reading. What the trade-off was, what you chose, and what it
cost. A decision with a reason you can reconstruct is worth more than a list of
technologies.

## What isn't done

Being specific about the gaps is more credible than implying there are none.
