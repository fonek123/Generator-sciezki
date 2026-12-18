# Generator-sciezki
Repository for Generator sciezki

## Kąty CNC – aplikacja na iPhone i iPad

Działa bez internetu. Wymaga iOS 17.5 lub nowszego.

### Masz Maca

1. Zainstaluj Xcode z App Store i otwórz `KatyCNC.xcodeproj`.
2. Xcode → Settings → Accounts: dodaj swoje konto Apple.
3. Kliknij projekt KatyCNC → Signing & Capabilities → wybierz swój Team.
   Jeśli identyfikator jest zajęty, zmień `pl.sobolewski.katycnc` na własny.
4. Podłącz iPhone'a, wybierz go u góry okna i naciśnij ▶.
5. Na iPhonie włącz Tryb dewelopera (Ustawienia → Prywatność i ochrona)
   i zaufaj swojemu kontu (Ustawienia → Ogólne → VPN i urządzenia).

### Nie masz Maca

1. Wgraj zmiany do tego repozytorium albo uruchom automat ręcznie (Actions → Run workflow).
2. W zakładce Actions otwórz „Aplikacja iOS”. Po zakończeniu pobierz
   `KatyCNC-ipa` i rozpakuj plik `KatyCNC-unsigned.ipa`.
3. Podpisz go i zainstaluj z komputera z Windows, np. programem Sideloadly.

### Jak długo działa instalacja

- Bezpłatne konto Apple: 7 dni, potem trzeba zainstalować ponownie.
- Apple Developer Program (płatny): rok, a także TestFlight i App Store.

## Wersja na ekran początkowy

Folder `docs` to ta sama aplikacja jako strona działająca offline.
Udostępnia ją GitHub Pages: Settings → Pages → gałąź `main`, folder `/docs`.
