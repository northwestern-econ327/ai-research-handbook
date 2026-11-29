# Setup guide — do this before January 4

Everything here is one-time setup, so class time can go to actual work. Budget **about an hour**, plus any time required for software installation.

Getting stuck somewhere is normal — note where, move on, and bring it to the first session.

## Checklist

- [ ] 1. ChatGPT or Claude account
- [ ] 2. VS Code installed, Codex or Claude Code extension working
- [ ] 3. Git installed
- [ ] 4. GitHub account and personal practice repo
- [ ] 5. Stata or R installed or accessible
- [ ] 6. World Bank microdata account (if applicable)
- [ ] 7. The five-minute test

---

## 1. ChatGPT or Claude

The course workflow uses an AI coding assistant. Choose one of the following:

- **ChatGPT / Codex:** Create an account at [chatgpt.com](https://chatgpt.com/). Codex is available on multiple plans, including the free plan, subject to usage limits. ChatGPT Plus provides additional capacity.
- **Claude / Claude Code:** Create an account at [claude.ai](https://claude.ai/). Check the [subscription options](https://claude.com/pricing) for access to Claude Code.

You do not need both. AI coding agents can consume your usage allowance more quickly than ordinary chatbot conversations. If you encounter financial or technical barriers, contact the teaching team.

::: {.callout-important}
## Northwestern's AI guidance

Microsoft Copilot is Northwestern University's recommended general-purpose AI tool and is available to students at no additional cost.

We recommend Codex or Claude Code for this course because of their integration with research code and GitHub. This does not override Northwestern's [Guidance on the Use of Generative AI](https://www.it.northwestern.edu/about/policies/guidance-on-the-use-of-generative-ai.html).

Do not share survey microdata, confidential information or restricted research materials with unauthorised AI tools.
:::

## 2. VS Code + your AI coding assistant

VS Code is a free code editor; the Codex and Claude Code extensions put an AI agent in a panel next to your code.

1. Download and install VS Code: [code.visualstudio.com](https://code.visualstudio.com/).
2. Open VS Code → click the **Extensions** icon in the left sidebar (four squares).
3. Search for **Codex** (published by OpenAI) or **Claude Code** (published by Anthropic) and install your chosen extension.
4. Open the assistant's panel and sign in with your account from Step 1.

Reference documentation if anything looks different:

- [Codex in VS Code](https://developers.openai.com/codex/ide)
- [Claude Code in VS Code](https://code.claude.com/docs/en/vs-code)

## 3. Git

Git tracks versions of your code. Concepts come later — right now, just install it.

- **Mac:** Open Terminal, type `git --version`, and press Enter. If Git is not installed, macOS will offer to install it.
- **Windows:** Download from [git-scm.com/downloads](https://git-scm.com/downloads) and install with the default options.

Then set your identity in Terminal or Git Bash, using an email address associated with your GitHub account:

```bash
git config --global user.name "Your Name"
git config --global user.email "your-email@example.com"
```

## 4. GitHub account and practice repo

1. Create an account at [github.com](https://github.com/) and add your Northwestern student email address.
2. Optionally, apply for the free [GitHub Student Developer Pack](https://education.github.com/pack). Verification can take a few days.
3. Create a personal practice repository: click **New repository** → name it `econ327-practice` → **Private** → check "Add a README" → Create.
4. In VS Code, open the Command Palette (`Cmd/Ctrl+Shift+P`) → type **Git: Clone** → paste your repo's URL → choose a folder on your computer.

Record your GitHub username — the teaching team will need it.

**Weekly projects:** Unlike your practice repo, each weekly research project will use a shared, private GitHub repository with your assigned research partners. Access instructions will be provided through Canvas.

You never have to type Git commands if you don't want to: the [Source Control panel](../materials/git_in_vscode.md) is all buttons, [GitHub Desktop](https://desktop.github.com/) is a friendly standalone app, and your AI assistant can help you use Git.

Want the concepts behind these steps? Short reads: [Terminal Basics](https://eabeam.github.io/teaching-ai/modules/b1-terminal-basics.html) and [Git & GitHub Essentials](https://eabeam.github.io/teaching-ai/modules/b2-git-github.html).

## 5. Stata or R

You may use either Stata or R throughout the course. You do not need to learn both.

### Stata

- Purchase a discounted student licence through [Stata Prof+](https://www.stata.com/order/new/edu/gradplans/student-pricing/), or
- Access Stata through Northwestern's [NUWorkspace](https://nuworkspace.northwestern.edu/) at no additional cost.

Open Stata and test:

```stata
display "Setup works!"
```

### R

- Download and install R from [cran.r-project.org](https://cran.r-project.org/).
- Optionally, install [RStudio](https://posit.co/download/rstudio-desktop/), a free editor designed for R.

Open R and test:

```r
print("Setup works!")
```

## 6. World Bank microdata account

Many of the datasets used in this course come from the World Bank's Living Standards Measurement Study (LSMS).

1. Go to the [LSMS catalogue](https://microdata.worldbank.org/index.php/catalog/lsms).
2. Create a free account.
3. Once you have chosen your country and survey, open its page, click **Get Microdata**, and follow the access instructions.

Other datasets listed in the syllabus may have separate access arrangements. Follow the instructions provided through Canvas.

Store survey data in authorised locations outside your GitHub repository. Never commit survey microdata to GitHub.

## 7. The five-minute test

You're done when all of these work:

1. Open your cloned `econ327-practice` folder in VS Code.
2. Open your AI coding assistant and ask it to create a file called `hello.do` (Stata) or `hello.R` (R) that displays "Setup works". Review and accept the change.
3. Run the file in Stata or R — confirm it works.
4. In VS Code's **Source Control** panel, stage the file, enter a message like `test: setup works`, click **Commit**, then **Push**. Refresh your repository on GitHub — the file should be there.
5. Edit your README on the GitHub website, commit the change, and use **Pull** in VS Code to retrieve it.

That's the entire quarter's workflow in miniature:

**Pull → agent writes → you review → run the code → check the output → commit → push.**

See you January 4!

---

## Nice extras (optional)

- A **Stata** syntax-highlighting extension — search "Stata" in the VS Code Extensions marketplace.
- The **R** extension for VS Code.
- Markdown preview is built in — open any `.md` file and press `Cmd/Ctrl+Shift+V`.
- **LaTeX Workshop** — useful if you choose to write papers in LaTeX.

---

## A note on running your code

There are two ways to run your code:

- **You run it:** open your `.do` file in Stata or `.R` file in RStudio as usual.
- **The agent runs it:** locally installed Stata supports batch execution, and R scripts can be run using `Rscript myfile.R`. Ask your agent to help identify the appropriate command for your computer.

If you use Stata through NUWorkspace, you may need to transfer and run your code manually.

Either way, the part that can't be delegated is the same: *you* read the output and decide whether it's right.

---

Adapted from [Emily Beam's AI-assisted research programming materials](https://github.com/eabeam/umd-dev-econ-ai/) for Economics 327 at Northwestern University. [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).