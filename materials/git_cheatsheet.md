# Git cheat sheet for economists

A quick reference for the commands you will use most often
when conducting collaborative research in Economics 327.

You do not need to memorise these commands. You can also use
the [VS Code Source Control panel](git_in_vscode.md) or ask
Codex or Claude Code to explain and assist with Git commands.

Always understand what a command will do before approving it.

---

## Setup (one-time)

```bash
git config --global user.name "Your Name"
git config --global user.email "your-email@example.com"
```

Use an email address associated with your GitHub account,
such as your Northwestern student email or your GitHub
private noreply email address.

---

## Starting a project

Each week, you will work with new research partners in a
shared GitHub repository.

| What you want | Command |
|---|---|
| Download your group's repository | `git clone <url>` |
| Enter the project folder | `cd <folder>` |
| Check the repository status | `git status` |
| Check which remote repository you are connected to | `git remote -v` |
| Create a new local repository from scratch | `git init` |

You will normally clone your assigned weekly repository rather
than create a new repository from scratch.

---

## Daily workflow

This is the sequence you will repeat throughout each project:

```
Pull → Edit → Test → Review → Stage → Commit → Push
```

Before starting work:

```bash
git status
git pull --ff-only
```

After editing and testing your code:

```bash
git status
git diff
git add <file>
git diff --staged
git commit -m "Descriptive message"
git push
```

| Command | What it does |
|---|---|
| `git status` | Show the current state of your working files and staging area |
| `git pull --ff-only` | Retrieve your partners' latest commits without automatically creating a merge commit |
| `git diff` | Review unstaged changes |
| `git add <file>` | Stage a specific file for the next commit |
| `git add .` | Stage all eligible changes (use cautiously) |
| `git diff --staged` | Review exactly what will be included in the next commit |
| `git commit -m "message"` | Save a snapshot of your staged changes |
| `git push` | Upload your commits to GitHub |

**Always pull before starting work and review your changes
before committing.**

If Git reports that a pull or push cannot be completed, stop
and inspect the problem before running additional commands.

For examples of descriptive commit messages, see
[Good commit messages](good_commit_messages.md).

---

## Inspecting history

| Command | What it does |
|---|---|
| `git log --oneline` | Show commit history in compact form |
| `git log` | Show detailed commit history |
| `git log --oneline <file>` | Show the history of a particular file |
| `git diff` | Show unstaged changes to tracked files |
| `git diff --staged` | Show staged changes |
| `git show <hash>` | Show what a particular commit changed |
| `git show <hash>:<file>` | Show a file as it existed at a particular commit |
| `git rev-parse HEAD` | Show the identifier of your current commit |

The commit identifier allows you to identify the precise
version of your code used to produce your research results.

---

## Undoing things

| Situation | Command |
|---|---|
| Unstage a file without deleting your edits | `git restore --staged <file>` |
| Discard unstaged edits to a file | `git restore <file>` |
| View an earlier version of a file | `git show <hash>:<file>` |
| Undo your most recent local, unpushed commit while keeping changes staged | `git reset --soft HEAD~1` |
| Reverse a previously shared commit by creating a new commit | `git revert <hash>` |

**Be careful:** `git restore <file>` discards unstaged edits.
These changes may not be recoverable.

Do not reset or rewrite shared repository history. If a commit
has already been pushed, discuss the problem with your research
partners before reversing it.

---

## Key concepts

**Repository (repo)**: A project folder whose files and history
are tracked by Git.

**Commit**: A snapshot of your tracked project files at a point
in time. Each commit has a unique identifier (hash), a message,
an author and a timestamp.

**Staging area**: A holding area between your working files
and a commit. You choose which changes to include in each commit.

**Remote**: A version of your repository stored on GitHub or
another server. `push` sends your commits there; `pull` brings
changes from there.

**Branch**: An independent line of development. You will
normally work on the `main` branch unless your group agrees
to use separate branches.

**HEAD**: A reference to your current position in Git's history,
normally the latest commit on your current branch.
`HEAD~1` refers to its first parent commit.

**Merge conflict**: A situation in which Git cannot automatically
combine changes made by different researchers.

---

## When things go wrong

### "I don't know what's going on"

```bash
git status
```

Read the output carefully. Git usually provides information
about what has happened and what you might do next.

You can ask your AI coding assistant to explain the output
before making any changes.

### "I committed a file I shouldn't have, but haven't pushed yet"

If the unwanted file was included in your most recent commit,
and that commit has not been pushed:

```bash
git reset --soft HEAD~1
git restore --staged <unwanted-file>
git diff --staged
git status
```

Once you have checked that only the intended changes are staged,
create the corrected commit.

If the file contains survey data or other restricted information,
do not push anything until you have confirmed that the file is
excluded from the commits you intend to share.

Add an appropriate rule to `.gitignore` where necessary.

### "I accidentally pushed restricted data to GitHub"

Stop and notify the teaching team immediately.

Do not assume that deleting the file in a subsequent commit
removes it from the repository's history.

Do not attempt to rewrite the repository's history yourself.

### "I want to see what a file looked like before I changed it"

```bash
git log --oneline <file>
git show <hash>:<file>
```

These commands let you inspect previous versions without
changing your current files.

### "Git won't let me push"

Your research partner may have pushed new commits while you
were working.

Start by inspecting the repository:

```bash
git status
git fetch
git log --oneline --all --graph
```

Do not force-push.

If your local and remote commits have diverged, ask your
AI coding assistant or the teaching team to explain how to
combine them without losing anyone's work.

### "My collaborator and I edited the same file"

Git may report a merge conflict when combining changes.

Open the affected file. Git marks conflicting sections with
`<<<<<<<`, `=======` and `>>>>>>>`.

Review both versions with your research partner and decide
which changes to retain.

Once the conflict has been resolved:

```bash
git add <resolved-file>
git commit
git push
```

These commands assume you are completing a merge operation.
Check `git status` for the instructions appropriate to your
current situation.

Never resolve a conflict by automatically discarding your
partner's changes.

### "I accidentally created a Git repository in the wrong folder"

Check which folder you are in and which repository Git is using:

```bash
pwd
git rev-parse --show-toplevel
```

Ask your AI coding assistant or the teaching team to help
you correct the problem.

Do not delete the `.git` directory unless you understand
which repository it belongs to and the consequences of
removing its history.

---

## Files to ignore

Use a `.gitignore` file to tell Git which untracked files
should normally be excluded.

Common entries for Economics 327 projects include:

```
*.dta
*.csv
*.rds
*.log
config_local.do
config_local.R
.DS_Store
```

See the [complete .gitignore template](econ_gitignore_template)
for the recommended course configuration.

The weekly project template already includes this file.

Never commit survey microdata, restricted research materials,
passwords, credentials or unapproved research outputs.

A `.gitignore` file does not remove previously tracked files
or prevent an AI assistant from accessing local data.

---

## Working with research partners

- Pull the latest changes before beginning work.
- Agree on which files each person will edit.
- Keep country-specific analyses in separate files where possible.
- Make small, meaningful commits.
- Use descriptive commit messages.
- Review changes before pushing.
- Communicate important changes to your partners.
- Never force-push or overwrite another student's work.

For example, a student working on Ghana might commit changes
to `code/cleaning/01_clean_Ghana_household.do`, while their
partner works on `code/analysis/a01_Nigeria_poverty.R`.

Working on separate files reduces the likelihood of merge
conflicts.

---

## Attribution

Adapted from the Git cheat sheet developed by Emily Beam as
part of [AI-assisted research programming](https://github.com/eabeam/umd-dev-econ-ai/).

The original materials draw on
[Thinking with Agents](https://eabeam.github.io/teaching-ai/)
and are licensed under
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

Adaptations for Economics 327 at Northwestern University
emphasise collaborative Git workflows, rotating research
partners, reproducibility and data protection.