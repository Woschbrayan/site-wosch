#!/usr/bin/env bash
# Runs ON THE SERVER, installed in /root/deploy-wosch/site-wosch/, outside the repository, so a merge cannot replace it.
# It is the only command the GitHub key can run. It always publishes main; changes here need a new install by hand.
set -euo pipefail
PROJECT=/root/projects/site-wosch
BASE=/root/deploy-wosch/site-wosch
exec 9>"$BASE/lock"
flock -w 1200 9 || { echo "Another deploy is still running."; exit 1; }

export GIT_SSH_COMMAND="ssh -i $BASE/github_read -o IdentitiesOnly=yes -o StrictHostKeyChecking=yes -o UserKnownHostsFile=$BASE/known_hosts_github"
cd "$BASE/repo"
git fetch --quiet origin main
git checkout --quiet --force --detach origin/main
git clean -fdxq
echo "Publishing $(git log -1 --format='%h %s')"

healthy() {
  for _ in $(seq 1 45); do
    curl -fsS -m 3 -o /dev/null https://woschsoftware.com/ 2>/dev/null && return 0
    sleep 2
  done
  return 1
}

npm ci --no-audit --no-fund --loglevel=error
npm run build --silent

# No --delete: the service pages, sitemap and robots.txt exist only on the server. index.html goes last, so its assets are already there.
cp "$PROJECT/index.html" "$BASE/index.previous.html"
rsync -a --exclude .DS_Store --exclude /index.html dist/ "$PROJECT/"
rsync -a dist/index.html "$PROJECT/"
healthy && { echo "Published."; exit 0; }
cp "$BASE/index.previous.html" "$PROJECT/index.html"
echo "The site did not answer. The previous home page was restored."
exit 1
