#!/usr/bin/env bash
# Drugie powiadomienie: raz w tygodniu, w losowy dzień i o losowej porze (9:00–21:59, czas polski).
# Termin na dany tydzień wynika z nazwy kanału i numeru tygodnia, więc nikt go nie przewidzi z kodu.
# Uruchamiane co godzinę; plik .losowy-wyslano pamięta tydzień, w którym już wysłano.
set -euo pipefail
export TZ=Europe/Warsaw

NOW=${NOW:-$(date +%s)}
WEEK=$(date -d "@$NOW" +%G-%V)

h=$(printf '%s' "$TOPIC-$WEEK" | sha256sum)
day=$(( 0x${h:0:4} % 7 + 1 ))      # 1 = poniedziałek … 7 = niedziela
hour=$(( 9 + 0x${h:4:4} % 13 ))    # 9…21
min=$(( 0x${h:8:4} % 60 ))
if [ "$day" = 4 ] && [ "$hour" = 12 ]; then hour=13; fi   # nie w tej samej godzinie co czwartkowe

monday=$(date -d "$(date -d "@$NOW" +%F) -$(( $(date -d "@$NOW" +%u) - 1 )) days" +%F)
target_day=$(date -d "$monday +$(( day - 1 )) days" +%F)
TARGET=$(date -d "$target_day $(printf '%02d:%02d' "$hour" "$min")" +%s)
echo "Tydzień $WEEK: termin $(date -d "@$TARGET" '+%A %F %H:%M')"

if [ "$(cat .losowy-wyslano 2>/dev/null || true)" = "$WEEK" ]; then echo "W tym tygodniu już wysłano."; exit 0; fi
wait=$(( TARGET - NOW ))
if [ "$wait" -gt 3600 ]; then echo "Jeszcze nie teraz."; exit 0; fi
if [ "$wait" -gt 0 ]; then echo "Czekam $wait s."; [ -n "${DRY:-}" ] || sleep "$wait"; fi
echo "send" > .losowy-do-wyslania
echo "$WEEK" > .losowy-wyslano
