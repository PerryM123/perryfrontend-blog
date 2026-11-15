# perryfrontend-blog

Personal blog built with [Jekyll](https://jekyllrb.com/), written in Markdown, hosted on GitHub Pages (repo: `PerryM123/perryfrontend-blog`).

## Local preview

> [!NOTE]
> Requires Docker

```sh
make up
```

Open <http://localhost:4000>. Livereload is on, and drafts are included. The first run builds the image and caches gems in a named Docker volume (`bundle`). After changing the `Gemfile`, run `docker compose down -v && make up`.

Other targets:

```sh
make build                   # one-off build into _site/
make new title="My Post"     # creates _posts/YYYY-MM-DD-my-post.md
make draft title="My Draft"  # creates _drafts/my-draft.md
```

## Writing a post

`make new title="My Post"` creates a dated file with front matter:

```yaml
---
layout: post
title: "My Post"
date: 2026-11-03 09:00:00 +0900
description: ""
---
```

Write Markdown below the front matter. `description` is used for SEO and social previews.

## Drafts

Drafts live in `_drafts/` with no date in the filename (`make draft title="..."`). They appear in `make serve` only. CI never builds with `--drafts`, so they are not published. To publish one, move it to `_posts/` and rename it `YYYY-MM-DD-title.md` (add a `date:` if you like).

## Publishing

```sh
git push origin main
```

The `Deploy Jekyll site to Pages` workflow (`.github/workflows/pages.yml`) builds and deploys on every push to `main`. It can also be run manually from the Actions tab.

## Random Notes
#### About Editing Gem files
Named volume for installed gems (seeded from the image on first use). Run `docker compose down -v` after changing the Gemfile to refresh it.

#### Deploy fails with "Your bundle only supports platforms"
`Gemfile.lock` must list the GitHub runner platform (`x86_64-linux`) as well as the local one (`aarch64-linux-gnu`). Check with `grep -A3 PLATFORMS Gemfile.lock`. If `x86_64-linux` is missing (e.g. the lockfile was regenerated from scratch), run this and commit `Gemfile.lock`:

```sh
docker run --rm -v "$PWD":/srv/jekyll -w /srv/jekyll ruby:3.3 bundle lock --add-platform x86_64-linux
```

Docker is used because the system Ruby on macOS is too old for the lockfile's Bundler version. This is not needed when editing the workflow `.yml`.

### About drafts

`_drafts/` articles are never published on build & deploy
