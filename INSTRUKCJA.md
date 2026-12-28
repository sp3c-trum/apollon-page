# Pierwsze uruchomienie (Windows)

Komendy wpisuj w Git Bashu, w folderze projektu.

1. Zainstaluj Node.js i GitHub CLI, potem otwórz nowe okno terminala:
   `winget install OpenJS.NodeJS.LTS` i `winget install GitHub.cli`
2. Zaloguj się: `gh auth login -s workflow`
3. Zainstaluj zależności i sprawdź projekt: `npm install`, potem `npm run check`
4. Zapisz i opublikuj:
   `git init -b main && git add . && git commit -m "Start"`
   `gh repo create moj-projekt --public --source . --push`
5. Załóż klucz na openrouter.ai/keys i uruchom: `bash scripts/ustaw-github.sh`
6. Zainstaluj aplikację CodeRabbit dla tego repo: github.com/marketplace/coderabbitai
7. Uruchom `claude` i wpisz `/start` razem z pomysłem.

# Na co dzień

- `/zadanie` – Claude bierze najstarsze zatwierdzone zgłoszenie i kończy na pull requeście.
- Etykieta `do-zrobienia` na pomyśle – Twoja zgoda na realizację.
- Przycisk Merge – Twoja zgoda na publikację.
- `gh workflow run pomysly.yml` – nowe pomysły od razu, bez czekania na poniedziałek.
- `gh variable set AUTOMERGE --body true` – drobne zmiany scalają się same po zielonym CI.

Folder `scripts`, `.github` i ustawienia Claude są zablokowane przed edycją przez Claude,
żeby nie mógł osłabić własnej kontroli. Jeśli trzeba je zmienić, zrób to ręcznie.
