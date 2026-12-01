git switch -c feature/invoice
git add invoice.c
git commit -m "Add invoice generation"


git fetch origin
git merge origin/main


git add invoice.c
git commit -m "Merge origin/main into feature/invoice"


git switch main
git pull --ff-only origin main
git merge --no-ff feature/invoice -m "Merge feature/invoice into main"
git push origin main
