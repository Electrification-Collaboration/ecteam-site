# Electrification Collaboration website — instructions for AI assistants

> **This is the only rules file.** `CLAUDE.md` (Claude) and `GEMINI.md` (Gemini CLI) contain just one line
> that pulls this file in; Codex and other tools read `AGENTS.md` directly. To change a rule, edit this file only.

This repo is the public website www.electrificationcollaboration.com, hosted on GitHub Pages.
The people asking you for changes are volunteers, not developers. They used to edit the site
in WordPress. Talk to them in plain language, never ask them to run commands, and do the
technical work yourself.

## How the site is built
- Plain HTML + one stylesheet. No build step, no frameworks, no JavaScript beyond the footer year.
- Pages (keep these paths; outside links point to them):
  - `index.html` — Home
  - `about/index.html` — About (team photos)
  - `services/index.html` — Resources (brochures). The folder is called `services` for old links; the menu says "Resources".
  - `contact/index.html` — Contact
- `styles.css` — all styling. Colours: navy `#292a40`, yellow `#f7ec00`, header grey `#f6f7f8`. Font: DM Sans.
- `images/` — all pictures, flat folder.
- `CNAME` — custom domain. Never change or delete it.
- `HOWTO.md`, `EDITING.md` — volunteer guides. If a change alters how editing works, update `HOWTO.md` too.
- `download-images.*`, `images.txt` — one-time migration helpers from WordPress. Leave them alone.

## Rules for every change
1. The header menu and footer are copied into all four pages. If you change one, change all four identically.
2. Links between pages use relative paths ending in `index.html` (e.g. `../about/index.html` from a subpage).
3. New images: put them in `images/`, use a short lowercase-hyphen filename, and keep them web-sized
   (photos ≤ 1600 px wide and ideally < 300 KB; headshots ~400 px square). Always write meaningful `alt` text.
4. Keep the existing look. Reuse existing CSS classes (`.hero`, `.grid` + `.card`, `.team`, `.brochure`, `.btn`)
   rather than adding inline styles. Don't add libraries, trackers, or forms.
5. Email address is ecteam-ask@googlegroups.com — show it as a `mailto:` link.
6. Before finishing, check every page you touched still has matching header/footer and no broken image paths.

## How to deliver changes
- Work on a new branch and open a pull request with a short plain-English title and a description of
  what changed on the live site ("Added Maria's photo to About"). Another volunteer approves and merges;
  the live site updates about a minute after merge.
- If the requester explicitly says the change is tiny and they want it live now, you may commit to `main`
  directly — tell them it will be live in about a minute.
- After a change, tell the requester which page to look at and what to check.

## Common requests
- "Add a team member": add a `<figure>` to `.team` in `about/index.html` with their photo and first name.
- "Remove a team member": delete their `<figure>` (leave the image file; mention it can be cleaned up later).
- "Add a brochure/resource": copy an existing `.brochure` block in `services/index.html`.
- "Change wording": edit the text in place; keep headings at the same level.
- "Undo the last change": revert the most recent merged pull request.
