#!/usr/bin/env bash
# Jednorazowa konfiguracja repozytorium na GitHubie. Wymaga: gh auth login
set -euo pipefail
repo=$(gh repo view --json nameWithOwner --jq .nameWithOwner)
echo "Konfiguruję $repo"

gh label create pomysl --color FBCA04 --description "Propozycja AI, czeka na wybór" --force
gh label create do-zrobienia --color 0E8A16 --description "Zatwierdzone, Claude może robić" --force
gh label create w-toku --color 1D76DB --description "Claude nad tym pracuje" --force

gh repo edit "$repo" --enable-auto-merge --enable-squash-merge --delete-branch-on-merge

if gh api "repos/$repo/rulesets" --jq '.[].name' | grep -qx "Ochrona main"; then
  echo "Ochrona main już istnieje."
else
  gh api "repos/$repo/rulesets" --method POST --input - >/dev/null <<'JSON'
{
  "name": "Ochrona main",
  "target": "branch",
  "enforcement": "active",
  "conditions": { "ref_name": { "include": ["~DEFAULT_BRANCH"], "exclude": [] } },
  "rules": [
    { "type": "deletion" },
    { "type": "non_fast_forward" },
    {
      "type": "pull_request",
      "parameters": {
        "required_approving_review_count": 0,
        "dismiss_stale_reviews_on_push": false,
        "require_code_owner_review": false,
        "require_last_push_approval": false,
        "required_review_thread_resolution": false
      }
    },
    {
      "type": "required_status_checks",
      "parameters": {
        "strict_required_status_checks_policy": false,
        "required_status_checks": [{ "context": "ci" }]
      }
    }
  ]
}
JSON
  echo "Dodano ochronę main: zmiany tylko przez pull request z zielonym CI."
fi

echo "Wklej klucz z openrouter.ai/keys (nie będzie widoczny):"
gh secret set OPENROUTER_API_KEY --repo "$repo"
echo "Gotowe."
