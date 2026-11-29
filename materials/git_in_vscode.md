# Git in VS Code

Everything Git does day-to-day lives in one place: the
**Source Control panel** — the branching icon in the left
sidebar (`Ctrl+Shift+G` — Control on Mac too).

## Reading the panel

- **A number badge** on the icon = outstanding file changes.
- Each changed file is listed with a letter:
  **M** modified · **U** new (untracked) · **D** deleted.
- In the file tree and editor tabs, changed files are also
  colour-tinted, and edited lines get a coloured bar in
  the margin — blue for changed, green for new.

## The daily loop (no terminal required)

1. **Pull** your research partners' latest changes:
   click the three-dot menu (`...`) → **Pull**.
2. **Edit your code** and run it in Stata or R.
3. **Click a changed file** in the panel → a side-by-side
   diff opens: old on the left, new on the right.
   *This is the step that matters — especially when the
   agent did the editing.*
4. **Stage** what you want to keep: click the `+` next
   to each file you want to commit.
5. **Type a message** in the box ("add weighted Ghana
   poverty statistics") and click **Commit**.
6. Click **Push** to share your commits with your partners,
   or **Sync Changes** to retrieve and upload changes.

## Working with research partners

- Pull before starting work.
- Agree on who is responsible for which files.
- Use separate country-specific files where appropriate.
- Commit and push regularly.
- If you encounter a merge conflict, review both versions
  with your partner before resolving it. Never simply
  overwrite their work.

## The undo moves

- **Discard changes** (right-click a file → Discard
  Changes): removes uncommitted edits. Be careful —
  these may not be recoverable.
- **Timeline** (bottom of the Explorer sidebar, with
  a file open): view previous versions of the file.
- Committed something incorrect? You can usually correct
  it in the next commit. Do not rewrite shared history.

## Or don't drive at all

Two legitimate alternatives:

- **[GitHub Desktop](https://desktop.github.com/)** —
  a standalone app that does the same loop with a
  friendly graphical interface.
- **Ask the agent** — Codex or Claude Code can help
  manage Git. Ask it to explain changes and suggest
  commit messages. You still read the diff and approve
  commits and pushes yourself — that part doesn't delegate.

For more help, see the [Git cheat sheet](git_cheatsheet.md).

---

Adapted from [Emily Beam's AI-assisted research programming
materials](https://github.com/eabeam/umd-dev-econ-ai/)
for Economics 327 at Northwestern University.
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).