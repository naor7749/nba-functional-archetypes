# Upload to GitHub

Recommended repository name:

```text
nba-functional-archetypes
```

## Option 1 - PowerShell commands

Open PowerShell inside the project folder and run:

```powershell
git init
git branch -M main
git add .
git commit -m "Initial commit: NBA functional archetypes analysis"
git remote add origin https://github.com/USERNAME/nba-functional-archetypes.git

git push -u origin main
```

Replace `YOUR_GITHUB_REPOSITORY_URL` with the HTTPS URL of the empty GitHub repository, for example:

```text
https://github.com/USERNAME/nba-functional-archetypes.git
```

## Option 2 - Included helper script

Run:

```powershell
.\upload_to_github.ps1 -RepoUrl "YOUR_GITHUB_REPOSITORY_URL"
```

The helper script initializes Git if needed, creates the first commit, configures the remote, and pushes the `main` branch.
