# GitHub upload guide

Recommended repository name:

```text
authority-to-visibility-amplification
```

Recommended short description:

```text
BANA 698 project analyzing influencer authority, early feedback, algorithmic amplification, engagement success, and conversion efficiency in promotional social media posts.
```

Recommended GitHub topics:

```text
business-analytics, social-media-analytics, influencer-marketing, algorithmic-amplification, engagement-analysis, digital-marketing, marketing-analytics, regression-analysis, promotional-content, r
```

## Option 1: Upload through the GitHub website

1. Go to GitHub and create a new repository.
2. Use the repository name above, or choose your own.
3. Choose Public or Private.
4. Do not initialize with a README, license, or gitignore because this folder already includes them.
5. Upload the contents of this folder.
6. Commit the files with this message:

```text
Add final BANA 698 project repository
```

## Option 2: Upload with Git commands

Open a terminal in this folder, then run:

```bash
git init
git add .
git status
git commit -m "Add final BANA 698 project repository"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/authority-to-visibility-amplification.git
git push -u origin main
```

Replace `YOUR-USERNAME` with your GitHub username. The remote repository must already exist on GitHub before running the `git remote add origin` and `git push` commands.

## Option 3: Upload with GitHub CLI

If GitHub CLI is installed and you are signed in, run this from inside the folder:

```bash
gh repo create authority-to-visibility-amplification --public --source=. --remote=origin --push
```

Use `--private` instead of `--public` if you do not want the repository visible publicly.

## Suggested first release title

```text
Final BANA 698 Project Repository
```

## Suggested release notes

```text
Initial release containing the final paper, CSUN abstract/signature PDF, presentation deck, presentation PDF, project dataset, codebook, dataset profile, reproducible R analysis template, references, and GitHub-ready repository metadata for the BANA 698 project "From Authority to Visibility".
```

## Before making the repository public

- Confirm all authors agree to make the project public.
- Confirm the dataset can be shared publicly.
- Remove any private comments, grade information, or instructor-only notes.
- Keep the repository private if there are school, employer, data-use, or copyright restrictions.
- Keep the All Rights Reserved license unless all authors agree to an open license.
