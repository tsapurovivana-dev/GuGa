$u = "https://" + "github.com" + "/tsapurovivana-dev/GuGa.git"
git remote set-url origin $u
git add -A
git commit -m "Update WebGL build"
git push -u origin main --force