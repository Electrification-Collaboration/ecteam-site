# How to update the Electrification Collaboration website

You don't need to know any code. You'll ask Claude to make changes in plain English.
For the full step-by-step guide (editing by hand or with Claude), see [HOWTO.md](HOWTO.md).

## One-time setup (about 10 minutes)
1. Create a free account at github.com and send your username to the site admin so they can invite you.
2. Accept the invitation email from GitHub.
3. Install the Claude desktop app and sign in. Claude Code needs a paid Claude plan.
4. In the Claude app, open the **Code** tab, connect your GitHub account when asked, and choose the
   **Electrification-Collaboration/ecteam-site** repository.

## Making a change
1. Open the Code tab and pick the website repository.
2. Describe what you want, for example:
   - "Change the heading on the home page to *Electrify your home!*"
   - "Add Maria to the About page" (attach her photo to the message)
   - "Add a new brochure to Resources called *Induction Cooking Guide*; here is the PDF link …"
   - "Fix the typo 'emmission' on the home page"
3. Claude will make the change and open a **pull request**, which is a proposed change.
4. Another volunteer (or you, once you're comfortable) opens the pull request link, looks at it, and clicks
   **Merge**. The live site updates about a minute later.

## If something goes wrong
Ask Claude: "Undo the last change to the website." Every version is saved, so nothing is ever lost.

## Tiny fixes without Claude
On github.com, open the page file (for example `about/index.html`), click the pencil ✏️ icon,
edit the words between the tags, and click **Commit changes**.
