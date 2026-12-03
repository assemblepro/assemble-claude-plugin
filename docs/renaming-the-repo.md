# Renaming this repo

The repo is `assemblepro/assemble-claude-plugin` but now serves ChatGPT too. A neutral name such as `assemblepro/assemble-ai-plugin` is better long term, but nothing breaks if it waits. Rename only when you can do every step below on the same day.

## What depends on the name

| Where | What it holds | What happens on rename |
|---|---|---|
| Claude directory listing (claude.ai/directory/manage) | The GitHub repo URL the plugin is read from | GitHub redirects the old URL, but the listing keeps the old one until you change it. Not confirmed how long the directory follows a redirect: update it the same day. |
| Users who ran `/plugin marketplace add assemblepro/assemble-claude-plugin` | The old repo as a git source | Git fetches follow GitHub's redirect, so updates keep working while the redirect exists |
| `.claude-plugin/plugin.json` `repository`, root `plugin.json` `repository`, README install command | The old URL | Shown to users; update in the same commit |
| ChatGPT listing | A ZIP you uploaded, not the repo | Not affected; the next ZIP carries the new URL |
| Marketplace `name` (`assemblepro`) and plugin `name` (`assemble-pro`) | Install ids, not the repo name | Keep them as they are. Changing these does break installs |

GitHub's redirect lasts until someone creates a new repo with the old name. Never do that.

## Steps

1. **Pick a quiet day** with no directory review in progress (a submission under review reads the repo).
2. **Branch:** update `repository` in both manifests and the install command in the README to the new name. Run `claude plugin validate .`. Merge to the default branch.
3. **Rename** in GitHub: Settings, General, Repository name.
4. **Same day, Claude directory:** open the listing at claude.ai/directory/manage and change the GitHub URL to the new name. If the form doesn't allow it, contact the directory team (mcp-review@anthropic.com handled listing questions as of November 2026) with the old and new URLs, and wait for their answer before step 3 next time.
5. **Check:**
   - `/plugin marketplace add assemblepro/<new-name>` installs in Claude Code.
   - `/plugin marketplace update assemblepro` still works on a machine that added the old name.
   - The plugin still shows in the Claude directory and installs in claude.ai.
6. **Archive** `assemblepro/assemble-chatgpt-plugin` with a README line pointing here. Archive it; don't delete it.
7. **Next ChatGPT submission:** build the ZIP with `scripts/build-chatgpt-zip.sh`. It picks up the new `repository` URL.

## If you'd rather not rename

That's fine. Users install by the plugin's own name (`assemble-pro`); the repo name only shows up in the Claude Code marketplace command and on GitHub. You can rename later, or never.
