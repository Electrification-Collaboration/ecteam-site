# ECteam Website HOWTO: Editing the Site

Dec 5, 2026 · Vijay

The Electrification Collaboration website is now four plain HTML pages and one stylesheet, kept in the GitHub repository [Electrification-Collaboration/ecteam-site](https://github.com/Electrification-Collaboration/ecteam-site) and served by GitHub Pages. WordPress is gone: any change is an edit to a text file, saved back to GitHub, and the site updates about a minute later.

This guide is for ECteam volunteers. You don't need to be a developer. There are two ways to make a change:

- **Part 1 — by hand.** Open the file, edit the words, save it back. Best for typos and small wording changes, and for understanding how the site fits together.
- **Part 2 — with Claude.** Describe the change in plain English; Claude edits the files, shows you a preview, and sends the change back to GitHub. Best for anything bigger: layout, fonts, new team members, new brochures.

**Where the site lives today:** [electrification-collaboration.github.io/ecteam-site](https://electrification-collaboration.github.io/ecteam-site/). Once DNS moves over, the same site will answer at www.electrificationcollaboration.com.

## Before you start: clone, pull, commit, push

GitHub has its own words for things editors already do. Think of it like a shared manuscript: GitHub holds the **master copy**, and you work on **your own copy** on your computer. Nothing you do on your copy reaches readers until you send it back.

| GitHub word | What it means for an editor | When you do it |
| --- | --- | --- |
| **Repository** ("repo") | The project folder holding the whole website: every page, picture and style. Ours is `ecteam-site`. | — |
| **Clone** | Download your own working copy of the master. | Once, the first time |
| **Pull** | Bring your copy up to date with changes others have made, like syncing to the latest draft before you edit. | Every time before you start editing |
| **Commit** | Save a labelled snapshot of your edits on your computer, with a one-line note like "Fixed typo on About page". It is still private. | When an edit is done |
| **Push** | Send your saved snapshots up to the master copy on GitHub. Pushed to `main`, they go live in about a minute. | When you're ready to publish |
| **Pull request** | "Please review before publishing": your change waits on GitHub until another volunteer approves it and clicks **Merge**. | For anything bigger than a typo |

The everyday rhythm is: **pull → edit → preview → commit → push.** If you forget to pull first and someone else changed the site meanwhile, GitHub will refuse your push and ask you to pull; do that and push again. Nothing is lost.

If you edit with Claude (Part 2), Claude does all of these steps for you. It still helps to know the words, because Claude will use them when it reports back.

# Part 1 — Editing by hand

## 1. Get a copy of the website from GitHub

You'll end up with a folder on your computer called `ecteam-site` that holds the whole website. This takes about 10 minutes the first time.

1. **Make a GitHub account** at [github.com](https://github.com) if you don't have one. Send your username to the site admin (Vijay).
2. **Accept the invite.** GitHub emails you an invitation to the *Electrification-Collaboration* organization. Click **Join**. Until you accept it you can look at the site's files, but you can't save changes.
3. **Install GitHub Desktop** from [desktop.github.com](https://desktop.github.com) and sign in with your GitHub account. It is a free app that does the GitHub plumbing with buttons instead of commands.
4. **Clone the repository** ("clone" just means download a copy you can edit). In GitHub Desktop choose **File → Clone repository**, pick **Electrification-Collaboration/ecteam-site** from the list, and choose where to put it, for example `Documents/GitHub`. Click **Clone**.
5. **Check it worked.** Click **Repository → Show in Finder** (Mac) or **Show in Explorer** (Windows). You should see `index.html`, `styles.css` and folders called `about`, `contact`, `images` and `services`.

Comfortable with a terminal? The same thing is one command: `git clone https://github.com/Electrification-Collaboration/ecteam-site.git`

## 2. What's in the folder

Each page of the site is one file called `index.html` inside its own folder; that keeps the old WordPress web addresses (`/about/`, `/services/`, `/contact/`) working. One file, `styles.css`, controls the look of every page.

| File or folder | Web address | What it is | Who edits it |
| --- | --- | --- | --- |
| `index.html` | `/` | Home page: big "electrify your life!" banner, intro, "Why electrify?" cards | You |
| `about/index.html` | `/about/` | About page: team photos and names | You |
| `services/index.html` | `/services/` | Resources page: the homeowner and renter brochures. The menu says "Resources"; the folder keeps its old name so old links still work | You |
| `contact/index.html` | `/contact/` | Contact page with the ecteam-ask@googlegroups.com email link | You |
| `styles.css` | — | Colours, fonts, spacing for all pages. Navy `#292a40`, yellow `#f7ec00`, font Poppins | Carefully: a change here changes every page |
| `images/` | `/images/…` | Every picture on the site, in one flat folder | Add new pictures here |
| `HOWTO.md` | — | This guide | Anyone |
| `EDITING.md` | — | Short how-to for volunteers | Anyone |
| `AGENTS.md` (with one-line `CLAUDE.md` and `GEMINI.md` pointers) | — | Standing instructions every AI assistant reads before a change (house rules, colours, how to deliver) | Admin |
| `README.md` | — | Setup notes: GitHub Pages and DNS | Admin |
| `download-images.*`, `images.txt` | — | One-time helpers used to copy pictures off WordPress | Leave alone |
| `CNAME` (added at DNS cutover) | — | Tells GitHub Pages the custom domain | Never edit or delete |

**Two things to know before you edit:**

- **The header menu and footer are copied into all four pages.** Change the menu on one page and you must make the same change on the other three.
- **HTML is text with tags around it.** You edit the words *between* the tags and leave the tags alone. For example, on the home page:

```html
<h1>electrify your life!</h1>
<p>swap out your gas appliances for electric ones</p>
```

`<h1>` is the big headline and `<p>` is a paragraph. Change `electrify your life!` and the headline changes.

## 3. Make a change by hand

Worked example: change the home page tagline from *swap out your gas appliances for electric ones* to *swap your gas appliances for clean electric ones*. You need a plain text editor. [VS Code](https://code.visualstudio.com) is free and colour-codes HTML; TextEdit (Mac, in plain-text mode) or Notepad (Windows) also work. Don't use Word or Google Docs, which add hidden formatting.

1. **Get the latest version first.** In GitHub Desktop click **Fetch origin**, then **Pull origin** if it appears. This picks up anyone else's changes so you don't edit an old copy.
2. **Open the file.** In your `ecteam-site` folder open `index.html` in your editor. (In GitHub Desktop, **Repository → Open in Visual Studio Code** does this in one click.)
3. **Find the words.** Use Find (Cmd+F / Ctrl+F) and search for `swap out`. You'll land on:

   ```html
   <p>swap out your gas appliances for electric ones</p>
   ```
4. **Edit only the words between the tags**, so it reads:

   ```html
   <p>swap your gas appliances for clean electric ones</p>
   ```
5. **Save** (Cmd+S / Ctrl+S).
6. **Preview it on your computer.** Double-click `index.html` in Finder or Explorer. It opens in your browser straight from your folder, before anyone else can see it. Check the banner shows the new tagline, then click the menu links to make sure the other pages still look right. After later edits, refresh the browser tab to see them.

Other common hand edits work the same way:

| To change… | Open | Look for |
| --- | --- | --- |
| A team member's name | `about/index.html` | `<figcaption>Name</figcaption>` |
| A brochure title | `services/index.html` | `<h2>Homeowner Information Brochure</h2>` |
| Home page card text | `index.html` | the `<p>` under the card's `<h3>` |
| The contact email | all four pages (it's also in the footer) | `ecteam-ask@googlegroups.com` |

If you break something, don't worry: until you save it back to GitHub (next step), nothing is live. In GitHub Desktop, right-click the file and choose **Discard changes** to start over.

## 4. Save it back to GitHub and see it live

The live site is built from the `main` branch on GitHub. Whatever lands on `main` is on the web about a minute later.

1. **Review.** In GitHub Desktop the **Changes** tab lists `index.html`. Click it: removed text shows in red, new text in green. Make sure only what you meant to change is there.
2. **Commit** ("commit" means save a labelled snapshot). Bottom left, type a short summary such as `Reword home page tagline` and click **Commit to main**.
3. **Push** (send it to GitHub). Click **Push origin** at the top.
4. **Watch it publish.** On GitHub, open the repo's **Actions** tab: a run called *pages build and deployment* appears, turning from yellow to a green tick in about a minute.
5. **Check it live.** Open [electrification-collaboration.github.io/ecteam-site](https://electrification-collaboration.github.io/ecteam-site/) and refresh (Cmd+Shift+R / Ctrl+Shift+R to skip the browser's cached copy). The new tagline should be there.

**Want someone to look first?** Instead of committing to `main`, click **Current branch → New branch**, name it (e.g. `tagline-wording`), commit and push there, then click **Create Pull Request**. A pull request is a proposed change: another volunteer reviews it on GitHub and clicks **Merge**, and only then does it go live. Use this for anything bigger than a typo.

**No app at all?** For a one-word fix you can edit on github.com: open the file, click the pencil icon, change the words, and click **Commit changes**.

**Undo.** Every saved version is kept. In GitHub Desktop open **History**, right-click the commit and choose **Revert changes in commit**, then push. The old wording is live again a minute later.

# Part 2 — Editing with Claude

## 5. Set up Claude with the website

Use the **Code** tab in the Claude desktop app, pointed at the website repository. There Claude can read every file, edit it, show a preview, and send the change back to GitHub itself. Claude Code needs a paid Claude plan.

1. **Install the Claude desktop app** from [claude.com/download](https://claude.com/download) and sign in.
2. **Open the Code tab** and connect your GitHub account when asked.
3. **Pick the repository.** Choose **Electrification-Collaboration/ecteam-site**. If you already cloned it in step 1, you can instead choose your local `ecteam-site` folder; both work.
4. **Check that Claude knows the house rules.** The rules live in `AGENTS.md`; Claude reads them automatically every session through a one-line `CLAUDE.md` that points to it. They tell Claude the page list, colours and font, to keep the header and footer identical on all four pages, to keep images web-sized, and to send changes as a pull request. You don't need to repeat any of that in your requests. To change a rule, edit `AGENTS.md` only.
5. **Say hello with a first prompt** to confirm it's working:

   > Give me a one-paragraph tour of this website: which pages it has, which file controls the look, and where the pictures are.

   If the answer mentions the four pages, `styles.css` and the `images` folder, you're set up.

**Bringing in new material.** Attach photos, PDFs or text straight into the chat message (drag and drop). Say where it should go, e.g. "this is Maria's headshot for the About page". Claude resizes the image, puts it in `images/` with a sensible name, and writes the alt text.

**No Code tab?** You can still draft in a regular Claude chat: make a Claude Project called *ECteam Website*, paste the contents of `AGENTS.md` into its instructions, and upload `index.html`, `styles.css` and the page you want to change. Claude will hand back an edited file, which you then save over the old one and commit by hand as in Part 1.

**Prefer another AI assistant?** Nothing about the site is tied to Claude: it's plain HTML in a GitHub repo, so any AI coding assistant that can open a GitHub repository or a local folder will work. Examples include OpenAI's ChatGPT and Codex, Google's Gemini and Gemini CLI, and GitHub Copilot. Two things to carry over:

- **The house rules.** They live in one file, `AGENTS.md`. Codex reads it automatically, Gemini CLI reads it through a one-line `GEMINI.md`, and Claude through a one-line `CLAUDE.md`. For any other tool, paste the contents of `AGENTS.md` into its instructions or at the start of your chat.
- **The workflow.** The prompts in section 7 work as written. If the tool can't preview or push for you, open the edited file in your browser to check it, then commit and push with GitHub Desktop as in Part 1.

## 6. Preview before anything goes live

Always look at a change before it reaches the live site. Ask for the preview up front and Claude will hold the change until you approve it.

**Start every session with:**

> Start a local preview of the site and open the home page. Don't commit or push anything until I say "ship it".

Claude runs a small web server on your computer and opens the site in the app's browser pane (or gives you a `localhost` link to open in your own browser). It's the real site, with every page and link working, but only you can see it.

Then, while you work:

- **"Show me the About page."** Jumps the preview to another page.
- **"Show me how it looks on a phone."** Narrows the preview to phone width. Check this for any layout or font change.
- **"Show me before and after."** Claude describes or screenshots what changed.
- **"Undo that."** Rolls back the last edit; nothing has left your computer yet.
- **"Ship it."** Claude commits the change and opens a pull request on GitHub (or pushes straight to `main` if you say it's a tiny fix). It gives you the link; once merged, the change is live at [electrification-collaboration.github.io/ecteam-site](https://electrification-collaboration.github.io/ecteam-site/) about a minute later.

**Second pair of eyes.** A pull request is itself a preview for others: share the link in the ECteam group and let another volunteer click **Merge**.

## 7. Targeted edits with Claude

The best requests name **the page**, **the thing on it** (quote the words you see), and **what it should become**. Say whether it's a one-page change or site-wide. Claude handles the HTML and CSS.

### Visual edits: fonts, colours, spacing

These usually change `styles.css`, so they affect every page. Always check them on a phone-width preview too.

| You want | Example prompt | What Claude changes |
| --- | --- | --- |
| A different font | "Switch the site font from Poppins to Inter. Keep the same weights. Show me the home page and About page." | The font import at the top of `styles.css` and the `body` font |
| Bigger or smaller text | "The body text is hard to read on a laptop. Make it about 10% larger everywhere, but leave the big banner headline alone." | The base font size in `styles.css` |
| Headline style | "The banner headlines are all lowercase. Make them Title Case on every page." | The `text-transform` rule on `.hero h1` |
| Colour tweak | "Make the buttons yellow with navy text instead of navy with white text. Keep the hover darker." | The `.btn` rules, using the existing yellow `#f7ec00` and navy `#292a40` |
| Spacing | "There's too much white space between sections on the home page. Tighten it by about a third." | Section padding in `styles.css` |
| Layout | "On the About page, show the team photos four across on a laptop instead of five." | The `.team` grid |
| One-off on a single page | "Only on the Resources page, make the brochure titles navy on a light grey band." | A new class used on that page only, not an inline style |

### Content edits on a specific page

| You want | Example prompt |
| --- | --- |
| Reword text | "On the home page, change the banner tagline to *swap your gas appliances for clean electric ones*." |
| Add a team member | "Add Maria to the About page after Radhika. Her photo is attached." (attach the photo) |
| Remove a team member | "Remove Bob from the About page." |
| Add a brochure | "Add a third brochure to Resources called *Induction Cooking Guide*. Front and back images are attached; the download link is …" |
| Add a home page card | "Add a fifth card to *Why electrify?* on the home page: title *Heat pump dryers*, two sentences on lower bills and no venting. Use `images/heat-pump-dryer.jpg`." |
| Fix a typo everywhere | "Search all pages for 'emmission' and fix the spelling." |
| Change the menu | "Add an *Events* item to the menu between Resources and Contact, linking to a new Events page with a short placeholder paragraph." (Claude updates the menu on all four pages) |

### Reusable prompts

Copy one of these, fill in the brackets, and paste it into the Code tab.

**Change wording**

```text
On the [page name] page, change "[the exact words you see now]" to "[the new words]".
Keep the heading level and styling the same. Show me a preview, then wait for "ship it".
```

**Visual change**

```text
I'd like to change how [thing: headlines / buttons / body text / spacing / photos] look
[on every page | only on the [page name] page].
Currently: [what bothers you]. I want: [what it should look like].
Stay within the site's navy/yellow colours and Poppins font unless I say otherwise.
Show me the change at laptop and phone width before committing.
```

**Add something to a page**

```text
Add [a team member / a brochure / a card / a paragraph] to the [page name] page,
[where: after X / at the bottom / as the first item].
Here are the details: [name, title, text, link]. [Files are attached.]
Match the style of the existing [team photos / brochures / cards]. Preview it, then wait for "ship it".
```

**Remove something**

```text
Remove [the thing, quoting its title or name] from the [page name] page.
Leave the image files in place. Preview it, then wait for "ship it".
```

**Site-wide check-up**

```text
Check every page for broken links, missing images, spelling mistakes, and any page whose menu or footer
doesn't match the others. List what you find before fixing anything.
```

**Ship it**

```text
Ship it: commit with a plain-English message and open a pull request. Tell me which page to check once it's merged.
```

## 8. Ground rules and troubleshooting

**Ground rules**

- Pull the latest version before you start (GitHub Desktop: **Fetch origin**; Claude does this itself).
- Anything bigger than a typo goes through a pull request so a second volunteer sees it.
- Keep page file names and folders as they are: `about/`, `services/`, `contact/`. Outside sites link to them.
- Never delete or edit `CNAME` once it's added at DNS cutover; the custom domain stops working without it.
- Photos go in `images/`, web-sized (under about 300 KB), with a description for screen readers. Claude handles this if you attach the photo.

| Problem | Fix |
| --- | --- |
| GitHub Desktop says **push rejected** or asks you to pull | Someone else changed the site. Click **Pull origin**, then **Push origin** again. |
| Change pushed but the site looks the same | Wait a minute, then hard-refresh (Cmd+Shift+R / Ctrl+Shift+R). Check the repo's **Actions** tab for a red cross; if there is one, ask Claude: "The last Pages deploy failed, find out why." |
| A page lost its styling or pictures | A file path broke. Ask Claude: "The [page] page lost its styling. Find and fix the broken path." |
| Menu differs between pages | Ask Claude: "Make the header and footer identical on all four pages, using the home page as the reference." |
| You want the previous version back | GitHub Desktop **History → Revert changes in commit**, or ask Claude: "Undo the last change to the website." |
| You can't push at all | Your invite to the Electrification-Collaboration organization hasn't been accepted, or you need write access. Ask the admin. |

Questions go to ecteam-ask@googlegroups.com.
