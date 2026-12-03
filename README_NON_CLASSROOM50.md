# Lab 03: Create Your Own Repository

These instructions are for students completing Lab 03 without GitHub Classroom 50. Use them to create your own GitHub repository from the Lab 03 template, then complete the lab in that repository.

## Before you begin

You need:

- A GitHub account.
- The link to the Lab 03 template repository provided by your instructor.
- Permission to create a repository in the GitHub account or organization you plan to use.

The instructor's repository must be enabled as a GitHub template. If **Use this template** is not available, contact your instructor for setup instructions.

Create your own repository from the template before opening a Codespace. Do not work directly in the template repository, and do not fork it unless your instructor specifically asks you to. Creating a repository from a template gives you an independent copy for your work.

## Part 1: Create your Lab 03 repository

1. Open the Lab 03 template repository: [CS271-Lab03-Fall2026](https://github.com/JohnsPFW/CS271-Lab03-Fall2026).
2. Above the file list, select **Use this template**, then select **Create a new repository**.
3. Under **Owner**, select your personal GitHub account or the organization specified by your instructor.
4. Enter a repository name that follows your course's naming directions. If no format was given, use a clear name such as `CS271-Lab03-Fall2026-yourusername`.
5. Set the repository visibility to the option required by your instructor. If no visibility was specified, ask before making coursework public.
6. Leave **Include all branches** unchecked unless your instructor tells you otherwise. The Lab 03 starter is on the template's default branch.
7. Select **Create repository**.

GitHub will create your copy. Confirm that the repository page shows your account or course organization as the owner. You should see the Lab 03 files, including `README.md`, `analysis.md`, `mystery.mem`, `Makefile`, and the `runtime` folder.

For screenshots of the current GitHub process, see [Creating a repository from a template](https://docs.github.com/en/repositories/creating-and-managing-repositories/creating-a-repository-from-a-template).

## Part 2: Open your repository in Codespaces

1. From your newly created repository, select **Code**.
2. Open the **Codespaces** tab.
3. Select **Create codespace on main**.
4. Wait for the Codespace to finish creating and for the project setup to complete. The first setup can take several minutes while required tools are installed.

Make sure you create the Codespace from your new repository, not from the instructor's template repository. See [Creating a codespace for a repository](https://docs.github.com/en/codespaces/developing-in-a-codespace/creating-a-codespace-for-a-repository) for GitHub's current instructions.

## Part 3: Run the simulation

In the Codespace terminal, run:

```bash
make sim
```

This builds and runs the pipelined processor testbench with the supplied `mystery.mem` program. The simulation should create `dump.vcd` in the repository root. Open that waveform in Surfer and follow [`surfer_walkthrough.md`](surfer_walkthrough.md).

If the command reports that `iverilog` or `vvp` is missing, first make sure the Codespace setup has finished. If another error occurs, save the full command and error text to include when asking for help.

## Part 4: Complete and submit your work

1. Record your observations and reasoning in [`analysis.md`](analysis.md).
2. In the Codespace terminal, commit and push the completed worksheet:

```bash
git add analysis.md
git commit -m "Complete Lab 03 pipeline analysis"
git push
```

3. Open your repository on GitHub and confirm that the latest commit contains your completed `analysis.md`.
4. Submit the URL of your repository using the method specified by your instructor.

Your instructor may require a specific repository name, visibility setting, or submission method. Follow those directions if they differ from the examples in this guide.
