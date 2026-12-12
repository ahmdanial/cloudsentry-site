# CloudSentry landing page

Source of <https://cloudsentry.ahmdanial.online>, the landing page for [CloudSentry](https://github.com/ahmdanial/cloudsentry), a read-only AWS security posture tool for small and medium enterprises.

- `index.html`, `assets/`: the page. It opens straight from disk.
- `branding/`: logos, design tokens and self-hosted OFL fonts (licences in `branding/fonts/`).
- `docs/`: the check catalogue and evaluation the page links to.
- `scripts/build-demo-site.sh`: builds `site/` for GitHub Pages (`.github/workflows/pages.yml` runs it on every push to `main`).

`assets/catalogue.js` is generated from the CloudSentry check catalogue by `scripts/build_demo_catalogue.py`, and `scripts/prerender.js` writes the static sample-scan HTML into `index.html`. Both run in a workspace where this repository sits next to a `cloudsentry/` checkout.
