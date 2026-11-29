# Git cheat sheet for economists

A quick reference for the commands you'll use most often when working with your research partners.

---

## Setup (one-time)

```bash
git config --global user.name "Your Name"
git config --global user.email "your-email@example.com"
```

Use an email address associated with your GitHub account.

---

## Starting a project

| What you want | Command |
|---|---|
| Download your group's repository | `git clone <url>` |
| Enter the project folder | `cd <folder>` |
| Create a new repo from scratch | `git init` |

Each week, you will normally clone your group's assigned repository.

---

## Daily workflow

This is the sequence you'll repeat constantly:

```
Pull → Edit → Review → Run → Verify → Stage → Commit → Push
```

| Command | What it does |
|---|---|
| `git status` | Show the current state of your repository |
| `git pull --ff-only` | Retrieve your partners' latest commits; stop if histories have diverged |
| `git diff` | Review your unstaged changes |
| `git add <file>` | Stage a file (mark it for the next commit) |
| `git add .` | Stage all eligible changes (use cautiously — check status first) |
| `git diff --staged` | Review what will be included in the next commit |
| `git commit -m "message"` | Save a snapshot with a descriptive message |
| `git push` | Upload your commits to GitHub |

Always pull before starting work. Review your changes before committing, especially when an AI agent did the editing.

---

## Inspecting history

| Command | What it does |
|---|---|
| `git log --oneline` | Show commit history (compact) |
| `git log` | Show commit history (full detail) |
| `git diff` | Show unstaged changes |
| `git diff --staged` | Show staged changes |
| `git show <hash>` | Show what a specific commit changed |
| `git show <hash>:<file>` | Show a file as it existed at a specific commit |
| `git rev-parse HEAD` | Show the current commit identifier |

---

## Undoing things

| Situation | Command |
|---|---|
| Unstage a file (undo `git add`) | `git restore --staged <file>` |
| Discard unstaged edits to a file | `git restore <file>` |
| Undo the last local, unpushed commit (keep changes staged) | `git reset --soft HEAD~1` |
| Reverse a shared commit with a new commit | `git revert <hash>` |
| See what a file used to look like | `git show <hash>:<file>` |

Be careful: discarded uncommitted edits may not be recoverable. Never rewrite shared repository history or force-push.

---

## Key concepts

**Repository (repo)**: A project folder tracked by Git.

**Commit**: A snapshot of your project at a point in time. Each commit has a unique hash (like `a3b8f2d`), a message, an author and a timestamp.

**Staging area**: A holding zone between your working files and a commit. You choose which changes go into each commit.

**Remote**: A copy of your repo on GitHub. `push` sends your commits there; `pull` brings commits from there.

**HEAD**: A reference to your current position in Git's history, normally the latest commit on your branch. `HEAD~1` refers to its first parent commit.

**Merge conflict**: Git cannot automatically combine changes made by different researchers.

---

## When things go wrong

**"I don't know what's going on"**

```bash
git status
```

Read the output carefully. Ask Codex or Claude Code to explain it if necessary.

**"I committed a file I shouldn't have (and haven't pushed yet)"**

If the unwanted file was first added in your latest unpushed commit:

```bash
git reset --soft HEAD~1
git restore --staged <unwanted-file>
git diff --staged
git status
```

Check the staged changes before recommitting. Add the unwanted file to `.gitignore` where appropriate.

If you have already pushed restricted data, notify the teaching team immediately. Deleting the file in a later commit does not remove it from Git's history.

**"I want to see what the file looked like before I changed it"**

```bash
git log --oneline <file>
git show <hash>:<file>
```

**"Git won't let me pull or push"**

Your partners may have made changes while you were working. Check `git status` and ask your AI assistant to explain how to combine the changes safely. Never force-push.

**"My collaborator and I edited the same file"**

If Git reports a merge conflict, open the file — Git marks conflicting sections with `<<<<<<<`, `=======` and `>>>>>>>`.

Discuss the changes with your partner, edit the file to retain the correct combined version, and follow the instructions in `git status` to complete the operation.

**"I accidentally ran git init in the wrong folder"**

Check the repository location with `git rev-parse --show-toplevel`. Ask for help before deleting anything.

---

## Files to ignore

Use a `.gitignore` file to tell Git which untracked files to skip. Common entries for economics projects:

```
*.dta
*.csv
*.rds
*.log
config_local.do
config_local.R
.DS_Store
```

See [`econ_gitignore_template`](econ_gitignore_template) for the complete version, already included in the weekly project template.

Never commit survey microdata to GitHub.

---

You can also do almost everything here through the [VS Code Source Control panel](git_in_vscode.md), without using the terminal.

Adapted from [Emily Beam's AI-assisted research programming materials](https://github.com/eabeam/umd-dev-econ-ai/) for Economics 327 at Northwestern University. [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).