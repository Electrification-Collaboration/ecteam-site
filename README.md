# Electrification Collaboration – static site

Plain HTML/CSS replacement for the old WordPress site at www.electrificationcollaboration.com.
Same URLs as before (`/`, `/about/`, `/services/`, `/contact/`), so existing links keep working.

## First-time setup
1. Download the images (do this before DNS moves): Windows `powershell -ExecutionPolicy Bypass -File .\download-images.ps1`, Mac/Linux `bash download-images.sh`.
2. Commit everything and push to GitHub.
3. Repo → Settings → Pages → deploy from `main` / root. At cutover, enter `www.electrificationcollaboration.com` as the Custom domain there (GitHub adds the CNAME file itself).
4. At your DNS host: `www` CNAME → `<github-user>.github.io`; apex A records → 185.199.108.153 / .109.153 / .110.153 / .111.153.

## Editing
Volunteers: start with [HOWTO.md](HOWTO.md).
Each page is a standalone `index.html`; shared look is in `styles.css`. Header/footer are repeated in each page.
