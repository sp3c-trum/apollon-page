# Specyfikacja

## Dla kogo i po co

Strona apollona, darmowego odtwarzacza lokalnej muzyki na Windows (C, GTK4, licencja MIT).

- **Dla kogo:** osoby z własną kolekcją FLAC/MP3, zmęczone ciężkimi aplikacjami.
- **Po co:** w 5 sekund zrozumieć, co to jest, i zobaczyć program w akcji.
- **Język strony:** angielski.

Główna rzecz pierwszej wersji to **góra strony**: nagłówek, zdanie opisu, przycisk
pobierania i okno programu z poświatą, która zmienia kolor po kliknięciu okładki.
Pozostałe sekcje są krótkie i opierają się na niej.

**Źródło faktów:** README i `docs/ROADMAP.md` prywatnego repozytorium programu
(stan: etapy M0–M7 gotowe). Na stronie piszemy tylko to, co tam jest. Nie linkujemy
do tego repozytorium.

## Pierwsza wersja

### Treść

| Wymaganie                | Gotowe, gdy                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
| ------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Góra strony              | Jedyny `h1` ma tekst „Your music. Your files.”. Pod nim jest zdanie: „A free, fast and lightweight music player for Windows that plays your own FLAC and MP3 files.”                                                                                                                                                                                                                                                                                                                                                                                                           |
| Przycisk pobierania      | Adres jest w jednym pliku (`src/config.ts`). Gdy jest pusty, przycisk ma tekst „Coming soon”, jest wyłączony i nie jest linkiem. Gdy jest wypełniony, to link „Download for Windows” pod ten adres. Oba przypadki mają test.                                                                                                                                                                                                                                                                                                                                                   |
| Okno programu i nagranie | Na górze jest okno programu: makieta „Albumy” z repozytorium programu w formacie WebP, która na razie zastępuje nagranie. Gdy nagranie powstanie, `video` ma `muted`, `playsinline`, `loop` i `poster` (makietę). Plik ma najwyżej 3 MB, co sprawdza test.                                                                                                                                                                                                                                                                                                                     |
| Poświata i okładki       | Obok okna jest 5 okładek SVG narysowanych od zera (pary kolorów z `docs/apollon-kolory.txt`). Kliknięcie okładki albo Enter/Spacja zmienia kolor poświaty za oknem i kolor akcentu, tak jak program bierze kolory z okładki. Wybrana okładka ma `aria-pressed="true"`, pozostałe `"false"`. Każdy akcent ma kontrast co najmniej 4,5:1 z tłem, co sprawdza test.                                                                                                                                                                                                               |
| Trzy funkcje             | Sekcja ma 3 karty, każda z obrazkiem z `public/media` i tekstem `alt`. **Fast and lightweight:** FLAC i MP3 do 24 bit/192 kHz, odtwarzanie bez przerw (gapless), brak ekranu ładowania przy ponad 10 000 utworów, wyszukiwanie poniżej 50 ms przy 20 000 utworów. **Looks good, your way:** motywy Dark, Light, Black OLED i Automatic, własne motywy CSS przeładowywane na żywo, akcent i poświata z okładki. **Listening stats:** plakietka „Planned”, statystyki i podsumowanie roku. Obrazki to makiety z podpisem „Design mockup” albo zaślepka „Screenshot coming soon”. |
| Prywatność               | Sekcja mówi: bez konta, bez telemetrii, muzyka i historia słuchania zostają na Twoim komputerze.                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
| Stan prac                | Dwie grupy. **Works:** odtwarzanie FLAC/MP3 bez przerw, biblioteka z okładkami i wyszukiwaniem, playlisty z importem i eksportem M3U, kolejka zapamiętywana po restarcie, motywy z kolorami z okładki, miniodtwarzacz, nakładka multimediów i klawisze multimedialne Windows, sterowanie z terminala. **Planned:** teksty piosenek i ReplayGain, instalator dla Windows, statystyki słuchania i podsumowanie roku. Żaden punkt z „Planned” nie jest pokazany jako działający.                                                                                                  |
| Stopka                   | Tekst „MIT License” i link do `https://github.com/sp3c-trum/apollon-page`. Na stronie nie ma żadnego linku do repozytorium programu.                                                                                                                                                                                                                                                                                                                                                                                                                                           |
| Udostępnianie linku      | W `head` są `title`, `meta description`, `og:title`, `og:description`, `og:image` (obrazek 1200×630 w `public/`) i `twitter:card`.                                                                                                                                                                                                                                                                                                                                                                                                                                             |

### Zasady techniczne

| Wymaganie                        | Gotowe, gdy                                                                                                                         |
| -------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------- |
| Bez frameworka i obcych skryptów | W `package.json` nie przybyło zależności do działania strony. Zbudowana strona nie ładuje nic z innych domen, co sprawdza test e2e. |
| Bez ciasteczek                   | Po wejściu na stronę `document.cookie` jest pusty, a `localStorage` nie jest używany.                                               |
| Szablon usunięty                 | Nie ma `src/czas.ts`, `tests/czas.test.ts` ani testu kalkulatora w `e2e/`. Są nowe testy dla strony.                                |
| Lekkie obrazki                   | Każdy obrazek w `public/media` waży najwyżej 400 KB, co sprawdza test.                                                              |
| Mały ekran                       | Na szerokości 360 px nie ma przewijania w poziomie, co sprawdza test e2e.                                                           |
| Klawiatura                       | Do przycisku, okładek i linków dochodzi się klawiszem Tab, a fokus jest widoczny.                                                   |
| Kontrast                         | Tekst ma co najmniej 4,5:1 z tłem. Kolor `glow_2` nigdy nie jest użyty jako kolor tekstu.                                           |
| Mniej ruchu                      | Przy `prefers-reduced-motion: reduce` nagranie nie odtwarza się samo (widać obraz zastępczy), a poświata zmienia się bez animacji.  |
| Font                             | Inter (z licencją OFL, z repozytorium programu) jest w repo strony jako WOFF2 i ładowany lokalnie.                                  |

## Wygląd

- Tylko ciemny motyw. Kolory, typografia i odstępy według `docs/apollon-kolory.txt`.
- Strona jest neutralna (szarości). Kolor mają tylko akcent, poświata i okładki.
- Pamiętany element: miękka poświata za oknem programu, która płynnie zmienia kolor po wybraniu okładki.
- Bez szablonowych gradientów w tłach, bez emoji, bez zmyślonych opinii i liczb.
- Nazwa „Spotify” nie pojawia się na stronie.

## Czego nie robimy

- Linków do repozytorium programu (jest prywatne).
- Konta, formularzy, ciasteczek, analityki, zewnętrznych czcionek i skryptów.
- Serwera i płatnych usług.
- Opisywania funkcji, których program nie ma, jako gotowych.

## Później

- Polska wersja strony.
- Prawdziwe zrzuty ekranu i nagranie zamiast makiet (makiety mają polski interfejs i pokazują przyszłe funkcje, np. przycisk „Tekst”).
- Adres pobierania, gdy powstanie instalator (etap M10 programu).
- Statystyki słuchania jako działająca funkcja (etap M11).
- Serwer sieciowy Subsonic i wersja na Linuksa, gdy powstaną. Wtedy trzeba uaktualnić sekcję o prywatności.
