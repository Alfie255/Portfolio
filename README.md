# Portfolio

A static portfolio website showcasing projects and work, hosted free on AWS (S3 + CloudFront).

## Stack

- Plain HTML, CSS, and JavaScript (no build step)
- Private S3 bucket + CloudFront CDN with HTTPS, provisioned with Terraform
- Fits inside the AWS free tier (details in [docs/deployment.md](docs/deployment.md))

## Structure

```
index.html          Single-page site
css/styles.css      Styling (dark theme, responsive)
js/projects.js      Project data — edit this to add or change projects
js/main.js          Renders the project cards, nav, and footer
infra/              Terraform: S3 bucket, CloudFront distribution, origin access control
deploy.sh           Syncs the site to S3 and invalidates the CloudFront cache
```

## Quick start

Serve locally with any static server, e.g. `python3 -m http.server 8000`.

To deploy to AWS, follow [docs/deployment.md](docs/deployment.md).

## Updating projects

Open `js/projects.js`, copy an existing entry, and fill in the title, description, tags, links, and status (`live` or `building`). The grid updates automatically.

