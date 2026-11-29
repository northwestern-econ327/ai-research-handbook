# Setup guide — do this before January 4

Everything here is one-time setup, so class time can go to actual research. You are not expected to have prior experience with statistical programming, GitHub or AI coding assistants.

Budget **about 1–2 hours**, plus any waiting time for GitHub student-benefits verification. **Start the GitHub verification today**, as it can take several days.

Getting stuck somewhere is normal — note where, move on, and bring it to the first session.

## Checklist

- [ ] 1. GitHub account and student benefits
- [ ] 2. VS Code installed
- [ ] 3. Codex or Claude Code installed and working
- [ ] 4. Git installed and configured
- [ ] 5. Stata or R installed or accessible
- [ ] 6. Personal practice repository created
- [ ] 7. World Bank microdata account, if applicable
- [ ] 8. The five-minute test

---

## 1. GitHub account and student benefits

GitHub is where you will store, share and collaborate on research code throughout the quarter.

Each week, you will work with different research partners in a shared GitHub repository. You only need to create your GitHub account once.

1. Create an account at [github.com](https://github.com/).
2. Add and verify your Northwestern student email address (`@u.northwestern.edu`). If you already have a GitHub account, you can use that account and add your Northwestern email.
3. Enable two-factor authentication in your account settings.
4. Apply for the free **GitHub Student Developer Pack**: [education.github.com/pack](https://education.github.com/pack).
5. Follow the instructions to verify your student status.

The Student Developer Pack provides access to a range of free
developer tools and services. These benefits are useful but are
not required to begin working with GitHub or the course's
recommended AI coding assistants.

Verification may take several days, so submit your application early. You can complete the remaining setup steps while waiting.

Record your GitHub username. The teaching team will need it to give you access to your weekly group repositories.

---

## 2. Visual Studio Code (VS Code)

VS Code is a free code editor that allows you to work with Stata, R, GitHub and AI coding assistants in one place.

1. Download and install VS Code: [code.visualstudio.com](https://code.visualstudio.com/).
2. Open VS Code.
3. Familiarise yourself with the following icons in the left sidebar:

| Icon / panel | Purpose |
|---|---|
| Explorer | View and organise your project files |
| Search | Find text or code across your files |
| Source Control | Track changes and work with GitHub |
| Extensions | Install additional tools |
| AI assistant / Chat | Interact with your AI coding assistant |

You do not need to understand all of these yet. We will use them throughout the quarter.

### Optional: syntax highlighting

Open the Extensions panel and install an extension appropriate for your chosen statistical software:

- **Stata:** search for a Stata syntax-highlighting extension.
- **R:** search for the R extension.

Syntax highlighting makes code easier to read but does not install the statistical software itself.

---

## 3. Set up an AI coding assistant

The course workflow uses AI to help you write, understand, debug and document research code.

We recommend one of two AI coding assistants:

- **OpenAI Codex**, accessed through your ChatGPT account.
- **Claude Code**, developed by Anthropic.

Both integrate with VS Code and can work alongside your code and permitted project files. They can suggest and edit code, help diagnose errors, explain unfamiliar commands and assist with GitHub.

You only need to set up one of these tools.

### Route A: ChatGPT and Codex

Codex is an AI coding assistant developed by OpenAI.

1. Go to [chatgpt.com](https://chatgpt.com/) and create an account or sign in to your existing account.
2. Open VS Code.
3. Open the **Extensions** panel in the left sidebar.
4. Search for **Codex** and install the extension published by **OpenAI**.
5. Open the Codex panel that appears in VS Code.
6. Sign in using your ChatGPT account.

Codex is available through several ChatGPT plans, including the free plan, although usage limits vary.

A ChatGPT Plus subscription ($20/month at the time of writing) provides additional usage capacity. You may find this useful given the amount of programming you will undertake throughout the quarter, but try the free option first.

If you reach your usage limit, you can continue working manually or return to the agent when your allowance resets.

Further guidance:

- [Codex IDE documentation](https://developers.openai.com/codex/ide)
- [Codex plans and usage limits](https://chatgpt.com/codex/pricing/)
- [Codex for students](https://developers.openai.com/community/students)

### Route B: Claude and Claude Code

Claude Code is an AI coding assistant developed by Anthropic. It provides similar functionality to Codex, including the ability to work with project files, write and debug code, and assist with Git.

1. Go to [claude.ai](https://claude.ai/) and create an account or sign in to your existing account.
2. Open VS Code.
3. Open the **Extensions** panel.
4. Search for **Claude Code** and install the extension published by **Anthropic**.
5. Open the Claude Code panel.
6. Sign in using your Claude account.

Claude Code generally requires an eligible paid Claude subscription or another supported billing arrangement. Claude Pro ($20/month at the time of writing) includes access to Claude Code, subject to usage limits.

Check the current subscription options before purchasing a plan. Agent-based programming can use your allowance more quickly than ordinary conversations in Claude.

Further guidance:

- [Claude Code in VS Code](https://code.claude.com/docs/en/vs-code)
- [Claude Code documentation](https://code.claude.com/docs/en/overview)
- [Claude subscription plans](https://claude.com/pricing)

### Which should I choose?

Both tools are suitable for the programming tasks you will undertake in Economics 327.

| Feature | ChatGPT / Codex | Claude / Claude Code |
|---|---|---|
| VS Code integration | Yes | Yes |
| Write and edit Stata and R code | Yes | Yes |
| Explain and debug code | Yes | Yes |
| Work with project files | Yes | Yes |
| Assist with Git and GitHub | Yes | Yes |
| Free coding-agent access | Available, subject to limits | Generally requires a paid plan |
| Individual subscription | ChatGPT Plus | Claude Pro |

If you already subscribe to ChatGPT or Claude, it makes sense to start with that platform. There is no need to subscribe to both.

The research workflow taught in this course is applicable to either tool.

### Using AI through your browser

You can also use ChatGPT or Claude directly through your web browser.

This is useful for:

- Understanding unfamiliar Stata or R commands.
- Asking questions about statistical methods.
- Explaining error messages.
- Generating short sections of code.
- Discussing alternative empirical approaches.

However, a standalone chatbot does not automatically have the same access to your local project files as an integrated coding assistant. You will generally need to copy permitted code between the chatbot and your editor.

For this reason, we recommend using Codex or Claude Code within VS Code for your research projects.

If you encounter financial or technical barriers to accessing a coding assistant, contact the teaching team.

::: {.callout-important}
## Northwestern University's guidance on AI tools

Microsoft Copilot is Northwestern University's recommended general-purpose generative AI tool and is available to students at no additional cost when accessed using Northwestern credentials.

The recommendation to use ChatGPT/Codex or Claude/Claude Code in Economics 327 reflects the particular requirements of AI-assisted statistical programming and collaborative research using GitHub. It should not be interpreted as a university-wide recommendation or an authorisation to share institutional or restricted research data with these services.

Students must comply with Northwestern's guidance on generative AI and all applicable data-use agreements.

See:

- [Northwestern IT — Getting Started with Generative AI](https://www.it.northwestern.edu/ai/tools-and-use-guidance/getting-started-with-generative-ai.html)
- [Northwestern Guidance on the Use of Generative AI](https://www.it.northwestern.edu/about/policies/guidance-on-the-use-of-generative-ai.html)
:::

### Giving your AI assistant research instructions

Throughout the course, you will use a common set of instructions that establish how an AI assistant should work with your research code.

These instructions cover data cleaning, statistical programming, reproducibility, collaboration and verification.

- **Codex:** uses the `AGENTS.md` file in your project repository.
- **Claude Code:** uses a `CLAUDE.md` file, which will reference the same research instructions.

Both files will be included in the weekly project template, so students using different AI assistants can work together while following the same research practices.

### Important: responsible AI use

AI tools are assistants, not substitutes for your own understanding.

Throughout the course:

- Review code before accepting or running it.
- Ask the AI to explain unfamiliar commands.
- Check that suggested variables actually exist in your dataset.
- Verify all statistical results.
- Do not approve unfamiliar or destructive commands.
- Do not allow AI to make important research decisions without your understanding and approval.
- Review changes before committing and pushing them to your group's repository.

Do not upload survey microdata, confidential information or restricted research materials to AI tools unless their use has been explicitly authorised.

Integrated AI assistants may be able to read files and execute commands on your computer. Keep restricted data outside AI-accessible workspaces, and disable or limit agent access when working with restricted information.

A `.gitignore` file prevents certain files from being tracked by Git; it does not prevent an AI assistant from reading them.

Personal ChatGPT and Claude accounts should only be used with information permitted under Northwestern's guidance and the relevant data-use agreements.

Further guidance:

- [Northwestern guidance on the use of generative AI](https://www.it.northwestern.edu/about/policies/guidance-on-the-use-of-generative-ai.html)
- [Northwestern IT — Coding responsibly with generative AI](https://rcdsdocs.it.northwestern.edu/tutorials/ai/genai-coding.html)

The course-specific AI policy is available on Canvas.

---

## 4. Git

Git tracks changes to your code over time. GitHub allows you to store those changes online and share them with your research partners.

You do not need to learn Git commands before the first class — right now, just install and configure it.

### Mac

Open Terminal and type:

```bash
git --version
```

If Git is not installed, macOS may offer to install the required command-line tools. Follow the installation instructions.

### Windows

Download Git from [git-scm.com/downloads](https://git-scm.com/downloads) and install it using the default options.

Open Git Bash or the VS Code terminal and check:

```bash
git --version
```

### Configure your identity

In Terminal, Git Bash or the VS Code terminal, enter the following commands, replacing the example name and email address with your own:

```bash
git config --global user.name "Your Name"
git config --global user.email "your-email@example.com"
```

Use an email address associated with your GitHub account. You can also use the private `noreply` email address provided in your GitHub email settings.

These settings identify the author of changes to your group's code.

### Git concepts

You will encounter the following terms throughout the quarter:

| Term | Meaning |
|---|---|
| Repository (repo) | A project folder whose changes are tracked by Git |
| Clone | Download a copy of a repository to your computer |
| Pull | Retrieve your research partners' latest changes |
| Commit | Record a version of your changes |
| Push | Upload your committed changes to GitHub |

You can perform most of these actions using the VS Code Source Control panel without typing Git commands.

Further reading:

- [Terminal Basics](https://eabeam.github.io/teaching-ai/modules/b1-terminal-basics.html)
- [Git & GitHub Essentials](https://eabeam.github.io/teaching-ai/modules/b2-git-github.html)
- [Git in VS Code](../materials/git_in_vscode.md)
- [Git cheat sheet](../materials/git_cheatsheet.md)

---

## 5. Statistical software: Stata or R

You may use either Stata or R for the empirical assignments in Economics 327.

You do not need to install or learn both. Choose the software you would like to use and follow the corresponding instructions below.

### Option A: Stata

Stata is widely used in empirical economics and is particularly useful for working with household survey data.

#### Accessing Stata

There are two main options:

**Option 1: Install Stata on your own computer.**

Stata offers discounted student licences through its student pricing programme. Stata/SE is sufficient for the course.

See [Stata student pricing](https://www.stata.com/order/new/edu/gradplans/student-pricing/).

**Option 2: Use Northwestern's NUWorkspace.**

Northwestern provides access to Stata through NUWorkspace, a virtual desktop environment accessible through your web browser.

1. Visit [NUWorkspace](https://northwestern.apporto.com/).
2. Sign in using your Northwestern credentials.
3. Locate and launch Stata.
4. Confirm that you can open the application.

Further information is available through the [NUWorkspace service guide](https://services.northwestern.edu/TDClient/30/Portal/Requests/Service/97/NUworkspace).

NUWorkspace is particularly useful if you do not want to purchase a Stata licence or cannot install Stata on your own computer.

Follow the course's data-storage instructions when accessing survey data through NUWorkspace.

#### Test Stata

Open Stata and enter the following command:

```stata
display "Setup works!"
```

You should see:

```text
Setup works!
```

#### Running Stata code

Stata scripts are called **do-files** and have the file extension `.do`.

You can write and edit a do-file in VS Code, then open and run it in Stata.

If Stata is installed locally, an AI coding assistant may also be able to run your do-files in batch mode and inspect the resulting log files.

This more advanced workflow is optional. You can complete the course by running your code manually in Stata.

If you are using NUWorkspace, your local AI coding assistant will generally not be able to execute Stata directly inside the remote desktop. Instead, edit the code and transfer permitted files to NUWorkspace before running them.

---

### Option B: R

R is a free, open-source statistical programming language that is widely used in economics, statistics and data science.

#### Install R

1. Visit [cran.r-project.org](https://cran.r-project.org/).
2. Select your operating system.
3. Download and install the appropriate version of R.

#### Choose an editor

You can write and run R code using either:

- **VS Code**, which integrates with AI coding assistants.
- **RStudio**, a free and widely used environment designed specifically for R.

RStudio is available at [posit.co/download/rstudio-desktop](https://posit.co/download/rstudio-desktop/).

If you choose RStudio, you can still use VS Code for AI-assisted editing and GitHub collaboration.

RStudio and VS Code are editors. You need R itself installed to execute R code locally.

#### Test R

Open R or RStudio and enter:

```r
print("Setup works!")
```

You should see:

```text
[1] "Setup works!"
```

#### Useful R packages

The following packages will be useful for working with survey data during the course:

| Package | Purpose |
|---|---|
| `haven` | Import Stata data files |
| `dplyr` | Clean and manipulate data |
| `ggplot2` | Create figures |
| `readr` | Import and export text-based data |
| `survey` | Analyse complex survey data |

You can install them using:

```r
install.packages(c(
  "haven",
  "dplyr",
  "ggplot2",
  "readr",
  "survey"
))
```

You only need to install each package once on a given R installation.

You do not need to understand these packages before the first class.

#### Running R code

R scripts have the file extension `.R`.

You can run an R script in RStudio, through R itself, or from a terminal using:

```bash
Rscript myfile.R
```

If R is configured correctly, your AI coding assistant may also be able to run scripts and help diagnose errors.

---

## 6. Create a personal practice repository

Before working with your research partners, you will create a small practice repository to learn the basic GitHub workflow.

This repository is for learning and experimentation. It is not your weekly assignment repository.

### Create your repository

1. Sign in at [github.com](https://github.com/).
2. Click **New repository**.
3. Name it `econ327-practice`.
4. Set the visibility to **Private**.
5. Select **Add a README file**.
6. Click **Create repository**.

### Clone it to your computer

Cloning creates a local copy of your GitHub repository that you can edit and work with.

1. Open VS Code.
2. Open the Command Palette using `Cmd+Shift+P` on Mac or `Ctrl+Shift+P` on Windows.
3. Search for **Git: Clone**.
4. Paste the URL of your practice repository.
5. Choose a folder you will remember, such as `Documents/Econ327`.
6. Open the cloned repository when prompted.

If asked to sign in to GitHub, follow the authentication instructions.

### Weekly group repositories

Your assessed research projects will be organised separately from this practice repository.

Each week, you will work with a new research partner or partners using a shared, private GitHub repository.

The teaching team will provide instructions for accessing your group's repository through Canvas.

The weekly repositories will use a common project template containing:

- Research and replication instructions.
- Stata and R programming templates.
- `AGENTS.md` instructions for AI coding assistants.
- Data access documentation.
- Research planning and decisions logs.
- AI-use documentation.
- A `.gitignore` file to help prevent accidental uploads of data.

For further guidance, see [Weekly research projects](../assignment/README.md).

### An alternative to installing software

If you need to view or make small edits to a GitHub repository, you can open it directly in your browser.

Open the repository on GitHub and press the `.` (full stop) key. This opens [github.dev](https://github.dev/), a browser-based version of VS Code.

You can edit and commit files there without installing Git or VS Code.

However, this browser editor does not provide a normal terminal or statistical computing environment. You will still need access to Stata or R to execute your research code.

---

## 7. Accessing primary survey data

At the beginning of the quarter, you will choose an African country and become familiar with the primary survey data available for that country.

You will develop your knowledge of these datasets throughout the quarter and compare your findings with those of your research partners.

The available countries and datasets are listed in the course syllabus.

### World Bank LSMS and LSMS-ISA data

Many students will use data from the World Bank's Living Standards Measurement Study (LSMS) or Integrated Surveys on Agriculture (LSMS-ISA).

1. Visit the [World Bank LSMS Microdata Catalogue](https://microdata.worldbank.org/index.php/catalog/lsms).
2. Create a free account.
3. Search for your chosen country and survey year.
4. Open the survey's catalogue page.
5. Review the available documentation and data access conditions.
6. Follow the **Get Microdata** instructions for the relevant survey.

Access requirements vary across surveys. Some data are immediately available, while others require registration or additional approval.

Background on the programme: [World Bank LSMS](https://www.worldbank.org/en/programs/lsms).

### Ghana Socioeconomic Panel Survey (GSPS)

Students specialising in Ghana will primarily use the Ghana Socioeconomic Panel Survey.

The GSPS is a collaboration between Northwestern University's Global Poverty Research Lab, the Institute for Statistical, Social and Economic Research at the University of Ghana, and Yale University's Economic Growth Center.

See [Yale Economic Growth Center — Survey Data](https://egc.yale.edu/data/survey-data) for information and links to the data.

Additional course-specific documentation and access instructions will be provided through Canvas.

### Other datasets

Depending on your chosen country and research question, you may also use other datasets listed in the syllabus.

These include:

- Ghana DIRTS.
- Ghana CBT midline.
- Mali Soro Panel.
- Nigeria Business Competition Panel.

Follow the data access instructions provided by the teaching team for these datasets.

### Working with survey data

When you begin exploring a dataset, familiarise yourself with:

- The survey questionnaire.
- Available survey waves.
- The organisation of the data files.
- Household, individual and other identifiers.
- Variable definitions and measurement units.
- Missing-value codes.
- Survey weights and sampling information.

You do not need to download every dataset before the first class.

### Data storage and confidentiality

**Do not upload survey microdata to GitHub.**

Your GitHub repository should contain your permitted research code and documentation, not the underlying survey data.

Original and intermediate datasets must be stored separately in accordance with the relevant data-use agreements and Northwestern's data-storage requirements.

Do not assume that a private GitHub repository or a shared cloud folder is automatically an approved location for research data.

---

## 8. The five-minute test

You are ready for the first class when you can complete the following exercise.

### Step 1: Open your practice repository

Open your cloned `econ327-practice` folder in VS Code.

### Step 2: Ask your AI assistant to create a file

If you are using Stata, ask:

> Create a file called `hello.do` that displays "Setup works!". Explain what the command does before making any changes.

If you are using R, ask:

> Create a file called `hello.R` that prints "Setup works!". Explain what the command does before making any changes.

Review the suggested code before accepting the changes.

If you are using a browser-based AI assistant, copy the suggested code into a new file yourself.

### Step 3: Run the code

Open the file in Stata or R and execute it.

Confirm that the expected message appears.

### Step 4: Commit and push

In VS Code:

1. Open the **Source Control** panel.
2. Review the file you have created.
3. Stage the change if prompted.
4. Enter a commit message such as `test: setup works`.
5. Click **Commit**.
6. Select **Push** or **Sync Changes**.

Refresh your practice repository on GitHub.

Your `hello.do` or `hello.R` file should now appear online.

### Step 5: Practise pulling changes

On the GitHub website, open your practice repository's `README.md` file and use the pencil icon to edit it.

Add a sentence confirming that you have completed the setup exercise, and commit the change.

Return to VS Code and use the Source Control panel to pull or synchronise the latest changes.

Confirm that the updated README now appears on your computer.

This is the collaborative research workflow in miniature:

> **Pull → agent writes → you review → run the code → check the output → commit → push**

If you have completed these steps, you have already used the main tools you will need throughout the quarter.

See you January 4!

---

## Nice extras (optional)

The following tools may be useful, but are not required before the first class:

- [GitHub Desktop](https://desktop.github.com/) — a graphical alternative for managing Git repositories.
- **Stata syntax highlighting** — makes do-files easier to read in VS Code.
- **R extension for VS Code** — provides additional features for working with R.
- **Markdown preview** — built into VS Code; open a `.md` file and press `Cmd+Shift+V` on Mac or `Ctrl+Shift+V` on Windows.
- **LaTeX Workshop** — useful if you choose to write research papers in LaTeX. Compiling LaTeX locally requires a separate TeX installation.

---

## Further help

If you encounter difficulties, record:

- Which setup step you are attempting.
- Your operating system.
- The software or tool you are using.
- The exact error message you receive.

You can ask an AI assistant to explain the error, but do not run unfamiliar commands without understanding what they do.

Bring any unresolved problems to the first class.

---

## Attribution

This setup guide is adapted from [AI-assisted research programming](https://eabeam.github.io/umd-dev-econ-ai/), developed by [Emily Beam](https://www.uvm.edu/cas/economics) (University of Vermont) for graduate development economics at the University of Maryland.

The original materials draw on [Thinking with Agents](https://eabeam.github.io/teaching-ai/) and are licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

Adaptations for Economics 327 at Northwestern University include university-specific resources, alternative AI coding assistants, Stata and R setup instructions, collaborative weekly research repositories, additional survey data sources and data-protection guidance.