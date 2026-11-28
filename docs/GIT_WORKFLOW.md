# Git Workflow - Employee Management Application

## Branch Structure

| Branch | Purpose | Created From |
|--------|---------|-------------|
| `main` | Final stable, integrated application | Initial |
| `backend` | All Laravel backend development | `main` |
| `frontend` | All Flutter frontend development | `main` |

## Workflow

### Step 1: Initialize
```bash
git init
git checkout -b main
# Create initial structure, docs, .gitignore
git add .
git commit -m "chore: initialize project structure"
```

### Step 2: Backend Development
```bash
git checkout -b backend main
# Develop Laravel backend
git add .
git commit -m "feat(backend): ..."
# Repeat commits for each logical change
git push origin backend
```

### Step 3: Frontend Development
```bash
git checkout -b frontend main
# Develop Flutter frontend
git add .
git commit -m "feat(frontend): ..."
# Repeat commits for each logical change
git push origin frontend
```

### Step 4: Integration
```bash
git checkout main
git merge backend --no-ff -m "merge: integrate backend"
git merge frontend --no-ff -m "merge: integrate frontend"
git push origin main
```

## Commit Message Convention

| Prefix | Scope | Usage |
|--------|-------|-------|
| `chore` | Initial setup, config, tooling | `chore: initialize project structure` |
| `feat` | New features | `feat(backend): add employee REST API` |
| `docs` | Documentation | `docs: add project specification` |
| `test` | Tests | `test(backend): add employee API tests` |
| `fix` | Bug fixes | `fix(frontend): correct date parsing` |
| `merge` | Branch integration | `merge: integrate backend and frontend` |

## Rules
- **Small commits**: One logical change per commit
- **No secrets**: Never commit .env, credentials, or API keys
- **Working code**: Each commit should be in a working state
- **Descriptive messages**: Clear, specific commit messages
- **No history rewrites**: Don't amend published history

## Conflict Resolution

When merging branches:
1. Run `git merge <branch>`
2. Resolve conflicts in conflicting files
3. Test the merged result
4. Commit the merge
5. Push to GitHub

## Verification

```bash
# Check all branches
git branch -a

# Verify commit history
git log --oneline --graph --all

# Check working tree status
git status

# Verify remote branches
git fetch origin
git branch -vv
```
