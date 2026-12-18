# Jest czwartek

W każdy czwartek o 12:00 (czas polski) wysyła powiadomienie push z linkiem do filmu.
Powiadomienie przychodzi przez darmową aplikację **ntfy**. Stuknięcie otwiera film.

## Jak dołączyć (iPhone)

1. Zainstaluj aplikację **ntfy** z App Store.
2. Stuknij **+** i wpisz nazwę kanału, którą dostaniesz od właściciela.
3. Zezwól na powiadomienia.

## Konfiguracja (raz, dla właściciela)

Nazwa kanału jest trzymana w sekrecie, bo repozytorium jest publiczne:
**Settings → Secrets and variables → Actions → New repository secret**,
nazwa `NTFY_TOPIC`, wartość: nazwa kanału ntfy.

## Test

Zakładka **Actions** → **Czwartek 12:00** → **Run workflow**. Powiadomienie przyjdzie od razu.

## Tekst powiadomienia

Tytuł: „Jest czwartek, godzina 12”, treść: „Ciekawe co u Maciasa”. Oba teksty są w pliku `.github/workflows/czwartek.yml`.

## Losowe powiadomienie

Raz w tygodniu, w losowy dzień i o losowej porze między 9:00 a 22:00, przychodzi drugie powiadomienie z innym filmem
(`.github/workflows/losowy.yml`). Zadanie sprawdza co godzinę, czy to już ten moment, a plik `.losowy-wyslano` pamięta,
w którym tygodniu już wysłano. Ręczny test: **Actions → Losowe powiadomienie → Run workflow** (wysyła od razu).

## Zmiana filmu

Edytuj `VIDEO` w pliku `.github/workflows/czwartek.yml`.

## Uwagi

- GitHub uruchamia zaplanowane zadania czasem z kilkuminutowym opóźnieniem.
- Kanały ntfy są publiczne: kto zna nazwę kanału, ten widzi powiadomienia. Podawaj ją tylko znajomym.
- W publicznym repozytorium GitHub wyłącza harmonogram po 60 dniach bez zmian; zadanie `keepalive` temu zapobiega.
