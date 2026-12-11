# Women in Tech 2027

Landing page for Women in Tech 2027, a one-day build event by GDGoC UPM on 10 January 2027.

Live at https://wit2027.bulba.workers.dev/

## Files

| Path | What it is |
|---|---|
| `index.html` | The site: HTML, CSS and JavaScript in one file |
| `preview/index.html` | A copy with a draft speakers section, at `/preview/`. Hidden from search engines. |
| `assets/` | Fonts, logos, committee photos, map data, calendar file, JavaScript libraries |
| `public/` | Files served from the root: `robots.txt`, `sitemap.xml`, `llms.txt`, redirects, cache rules, the 404 page |
| `deploy.sh`, `wrangler.jsonc` | Publish to Cloudflare Workers |

The two pages share no code, so a change to one usually needs making in the other.

## Run locally

There is no build step. Serve the folder:

```sh
python3 -m http.server 8417
```

Then open http://localhost:8417/.

## Deploy

```sh
./deploy.sh --dry-run   # list the files that would be published
./deploy.sh             # publish
```

Needs Node and a Cloudflare login (`npx wrangler login`). Only the pages, the assets they name and `public/` are uploaded. The script first checks the pages for JavaScript syntax errors and publishes nothing if it finds one.

Fonts and libraries are cached by browsers for a year. To change one, give the file a new name.

## Registration link

Set `REGISTER_URL` in both pages:

- Empty: the final Register button says the link opens soon.
- The form's address: every Register button opens the form.
- `"closed"`: the buttons go away and the page says registration has closed. This also happens by itself when the event ends.

Also update the registration line in `public/llms.txt`, which AI assistants read.

## How it works

- GSAP and Lenis handle scrolling and animation. Three.js draws the background, the pills and the footer rocket. All three are in `assets/vendor/`, with the version in each file name, so the page loads nothing from other sites.
- The campus map is drawn on a 2D canvas from `assets/campus.json`, which comes from OpenStreetMap.
- With reduced motion turned on, the page skips the animation and 3D. Without WebGL, it skips the 3D only.

Map data © OpenStreetMap contributors.
