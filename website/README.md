# newsk.dev website

The public Newsk website: one static HTML page, no build step. Served at
[newsk.dev](https://newsk.dev) through GitHub Pages (`CNAME` = `newsk.dev`).

## Files

| Path | What it is |
|---|---|
| `index.html` | The whole site (inline CSS + scroll animation script) |
| `fonts/` | JetBrains Mono webfonts (OFL) |
| `CNAME` | GitHub Pages custom domain |
| `CREDITS.md` | Photo credits and template attribution |

## Edit

```sh
cd website
python3 -m http.server 8000   # preview at http://localhost:8000
```

Edit `index.html`, commit, and GitHub Pages publishes the branch. Photography
comes from Wikimedia Commons; see [`CREDITS.md`](CREDITS.md) for licenses before
replacing an image.

Template: [8B repair-shop template](https://8b.com/templates/reflow/) (MIT).
