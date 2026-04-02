# Kerala Connect — Landing Website

Static marketing/landing site for the Kerala Connect app. Uses the same dark theme and accent colors as the Flutter app.

## Run locally

Open `index.html` in a browser, or use a simple server:

```bash
# From project root
cd website
python -m http.server 8080
# Then open http://localhost:8080
```

Or with Node: `npx serve website -p 8080`

## Deploy

The site is plain HTML/CSS (no build step). You can deploy the `website/` folder to:

- **Vercel** — drag-and-drop the `website` folder or connect the repo and set root to `website`
- **Netlify** — same: set publish directory to `website`
- **GitHub Pages** — push the repo and set source to the branch and folder `website`
- **Any static host** — upload the contents of `website/` to your server

## Update store links

When the app is on the stores, edit `website/index.html` and set the `href` of the App Store and Google Play buttons in the `#download` section to your real store URLs.
