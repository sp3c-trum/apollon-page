#!/usr/bin/env bash
# Zleca GitHubowi scalenie PR-a po zielonym CI, ale tylko dla bezpiecznych plików.
set -euo pipefail

# Bez wymaganego testu „ci” GitHub scaliłby zmianę od razu, dlatego najpierw to sprawdzamy
wymagane=$(gh api "repos/$GITHUB_REPOSITORY/rules/branches/main" \
  --jq '[.[] | select(.type == "required_status_checks") | .parameters.required_status_checks[].context] | index("ci") != null')
if [ "$wymagane" != "true" ]; then
  echo "Gałąź main nie wymaga testu ci. Uruchom scripts/ustaw-github.sh."
  exit 1
fi

pliki=$(gh api --paginate "repos/$GITHUB_REPOSITORY/pulls/$PR/files" --jq '.[] | .filename, (.previous_filename // empty)')
if [ -z "$pliki" ]; then echo "Brak zmienionych plików."; exit 1; fi

# Zależności, automatyzacja i ustawienia zawsze czekają na człowieka
if ryzykowne=$(grep -vE '^(src|tests|e2e|public)/|^index\.html$|^README\.md$' <<<"$pliki"); then
  printf 'Czeka na Twoją decyzję, bo zmienia:\n%s\n' "$ryzykowne"
  gh pr merge "$PR" --repo "$GITHUB_REPOSITORY" --disable-auto || true
  exit 0
fi
gh pr merge "$PR" --repo "$GITHUB_REPOSITORY" --auto --squash
