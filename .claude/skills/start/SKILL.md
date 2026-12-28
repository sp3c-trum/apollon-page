---

name: start
description: Zakłada nowy projekt z tego szablonu. Przeprowadza wywiad, pisze specyfikację i dzieli pracę na małe zadania.
disable-model-invocation: true
---

Pomysł użytkownika: $ARGUMENTS

Użytkownik dopiero zaczyna. Tłumacz prostym językiem i sam wybieraj szczegóły techniczne.

1. Zadaj najwyżej 5 pytań naraz: dla kogo to jest, jaki problem rozwiązuje, co musi umieć pierwsza wersja, czego ma nie robić, jak ma wyglądać.
2. Utnij pierwszą wersję do jednej głównej funkcji. Resztę wpisz do sekcji „Później”.
3. Uzupełnij `docs/SPEC.md`. Każde wymaganie ma mieć warunek, który da się sprawdzić.
4. Pokaż specyfikację w skrócie i poczekaj na zgodę.
5. Zmień nazwę w `package.json`, tytuł i opis w `index.html` oraz `README.md`.
6. Zapisz to na gałęzi `claude/start` i otwórz pull request. Gałąź `main` przyjmuje zmiany tylko w ten sposób.
7. Podziel pierwszą wersję na 3–6 zadań. Załóż je jako zgłoszenia na GitHubie z etykietą `do-zrobienia`, w kolejności wykonywania. W każdym wpisz sekcję „Gotowe, gdy”.
