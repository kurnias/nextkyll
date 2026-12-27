# nextkyll

A minimal, gallery-first Jekyll theme for a personal site: a home page with a
short intro, a blog, a projects collection, and a photo gallery laid out as a
bento grid. Light and dark modes follow the visitor's system setting and can
be switched from the header.

Demo: [sind.hu](https://sind.hu)

## Features

- Layouts for the home page, blog index, posts, projects index, project pages,
  plain pages and a photo gallery.
- Photo gallery as a bento grid packed at build time, with larger tiles for
  highlighted photos and a lightbox (see [Photo gallery](#photo-gallery)).
- Light and dark modes, remembered per visitor, without a flash on load.
- SEO tags and a sitemap (jekyll-seo-tag and jekyll-sitemap are dependencies
  of the theme), and the feed link when jekyll-feed is enabled.
- Footer links with icons for GitHub, Instagram, LinkedIn, X and Bluesky.
- Page language from `lang` in `_config.yml` or in a page's front matter.

## Installation

The theme is not published on RubyGems yet; install it from GitHub. In your
site's `Gemfile`:

```ruby
gem "jekyll", "~> 4.4"
gem "nextkyll", git: "https://github.com/kurnias/nextkyll"
```

In `_config.yml`:

```yaml
theme: nextkyll

plugins:
  - nextkyll       # filters for the photo gallery
  - jekyll-feed    # optional: feed and its link in every page
```

Then run `bundle install` and `bundle exec jekyll serve`.

jekyll-seo-tag and jekyll-sitemap come with the theme and are loaded by
Jekyll automatically. The `nextkyll` entry under `plugins:` loads the theme's
own Ruby code (the photo gallery filters); without it the gallery shows plain
square tiles.

**GitHub Pages:** the classic Pages builder only runs its own list of
plugins and themes. Build the site with a GitHub Actions workflow
(`bundle exec jekyll build`, then upload the `_site` folder with
`actions/upload-pages-artifact` and `actions/deploy-pages`).

## Configuration

All keys are optional.

```yaml
title: Your Name                  # site name in the header, footer and <title>
description: Notes and projects   # SEO description; home page text if it has none
lang: en                          # <html lang>; a page can override it with lang
hero_title: Hi, I build things.   # heading of the home page
profile_image: /assets/images/profile.jpg  # picture on the home page

footer_social:                    # icons in the footer
  - name: github                  # github, instagram, linkedin, x or bluesky
    url: https://github.com/you
    label: GitHub                 # optional: tooltip and screen reader text
  - name: bluesky
    url: https://bsky.app/profile/you.example

photos:
  dir: /assets/images/photos/     # folder of the photo gallery
  seed: summer                    # any text; changes the gallery arrangement
```

Projects are a collection. Jekyll does not pick layouts for posts and
projects by itself, so set them with `defaults`:

```yaml
collections:
  projects:
    output: true
    permalink: /projects/:name/

defaults:
  - scope:
      path: ""
      type: posts
    values:
      layout: post
  - scope:
      path: ""
      type: projects
    values:
      layout: project
```

## Pages and layouts

The header links to `/blog/`, `/projects/` and `/photos/`, so create a page for
each of them.

| Layout | For | Front matter it reads |
|---|---|---|
| `home` | the home page (`index.md`) | page content as the intro (otherwise `description`) |
| `blog` | the list of posts (`permalink: /blog/`) | `title` |
| `post` | posts in `_posts/` (set by the `defaults` above) | `title`, `date`, `image` (featured picture) |
| `projects` | the list of projects (`permalink: /projects/`) | `title`, `description` |
| `project` | a project in `_projects/` | `title`, `year`, `stack`, `image`, `gallery` (list of image paths) |
| `photos` | the photo gallery (`permalink: /photos/`) | `title`, `photos_dir` |
| `page` | any other page (about, 404) | `title` (the heading is left out without one) |

In the projects list, projects are sorted by `order` and show `excerpt` (or
`description`), `stack` and `year`.

Example `_projects/weather-station.md`:

```markdown
---
title: Weather station
year: 2026
order: 1
stack: ESP32, MQTT
excerpt: A solar-powered station that reports every five minutes.
image: /assets/images/projects/weather-station.jpg
gallery:
  - /assets/images/projects/weather-station-board.jpg
---

How it was built…
```

## Photo gallery

The `photos` layout shows every image in a folder as a "bento" grid: 3 columns
on wide screens, 2 on narrow ones, with each photo in a tile close to its shape.
The grid is laid out at build time so it packs without holes.

1. Enable the theme plugin in `_config.yml` (see [Installation](#installation)):

   ```yaml
   plugins:
     - nextkyll
   ```

2. Create a page, for example `photos.md`:

   ```yaml
   ---
   layout: photos
   title: Photos
   permalink: /photos/
   ---
   ```

3. Put JPEG, PNG, WebP, AVIF or GIF files in `assets/images/photos/`. Photos are
   ordered by file name, and their alt text is the file name. A file name that
   starts with `hlp_` (highlight) gets a large tile; the prefix is left out of
   the alt text.

Optional settings in `_config.yml`:

```yaml
photos:
  dir: /assets/images/photos/ # folder of the photos; a page can set photos_dir instead
  seed: summer                # any text; changes the arrangement
```

The plugin is pure Ruby with no extra gems. GitHub Pages builds with plugins
only when the site is built by a GitHub Actions workflow; the classic Pages
builder ignores the plugin. Without the plugin the layout still works and shows
every photo as a plain square tile.

## Customizing

Styles are Sass partials in `_sass/` (`core/`, `components/`, `pages/`),
imported by `assets/css/main.scss`. To change them, copy that file or a
partial into your site under the same path; files in your site take
precedence over the theme's. Layouts and includes are overridden the same
way.

The theme loads the Inter font from Google Fonts.

## Development

Clone the repository and run `bundle install`. To work on the theme against a
real site, point the site's `Gemfile` at your clone:

```ruby
gem "nextkyll", path: "../nextkyll"
```

Bug reports and pull requests are welcome at
[github.com/kurnias/nextkyll](https://github.com/kurnias/nextkyll).

## License

The theme is available as open source under the terms of the
[MIT License](LICENSE.txt).
