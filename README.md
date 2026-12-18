# Portfolio

A static portfolio website showcasing projects and work, hosted free on AWS (S3 + CloudFront).

## Stack

- Plain HTML, CSS, and JavaScript (no build step)
- Hosted free on GitHub Pages with HTTPS
- Optional Terraform setup under `infra/` for an AWS S3 + CloudFront deployment (see [docs/deployment.md](docs/deployment.md))

## Structure

```
index.html          Single-page site
css/styles.css      Styling (dark theme, responsive)
js/projects.js      Project data — edit this to add or change projects
js/main.js          Renders the project cards, nav, and footer
infra/              Optional AWS deployment (Terraform)
```

## Quick start

Serve locally with any static server, e.g. `python3 -m http.server 8000`.

The site deploys automatically: every push to `main` is published to
https://alfie255.github.io/Portfolio/ by GitHub Pages within a minute.

## Updating projects

Open `js/projects.js`, copy an existing entry, and fill in the title, description, tags, links, and status (`live` or `building`). The grid updates automatically.

