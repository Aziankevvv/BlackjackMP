# CC Blackjack Multiplayer

## Vier Spieler einrichten

Auf dem Hauptcomputer `gamefix.lua`, `setup-four-players.lua` und `blackjackMP/cards.lua` installieren. Das Einrichtungsprogramm mit `setup-four-players` starten und dieselbe Diskette nacheinander in die vier Laufwerke von links nach rechts einlegen. Die Zuordnung wird unter `blackjackMP/drives.cfg` gespeichert. Nach einem Umbau das Einrichtungsprogramm erneut ausführen.

Die Mirror-Kanäle von links nach rechts sind **10, 40, 20, 30**. Damit behalten die drei bisherigen Spieler ihre bisherigen Kanäle. Für den neuen zweiten Platz kann `mirror-player-4.lua` als `startup.lua` verwendet werden; die Dateien `logo.nfp`, `card.nfp` und `cardBack.nfp` müssen auf diesem Spielercomputer im Hauptverzeichnis liegen. Sein Modem ist standardmäßig `bottom`. Direkt angeschlossene Speaker werden automatisch erkannt. Wenn der Speaker über das Kabelnetz angeschlossen ist, spielt der Mirror-Client bei der ersten Einrichtung der Reihe nach Töne ab: Am Computer `y` eingeben, wenn der Ton am neuen Platz zu hören ist, sonst `n`. Die Auswahl wird in `blackjack-mirror-speaker.cfg` gespeichert.

Eine Runde startet, sobald mindestens zwei Einsätze bestätigt wurden und der anschließende Countdown von zehn Sekunden abgelaufen ist. Jeder weitere bestätigte Einsatz setzt den Countdown auf zehn Sekunden zurück. Der erste Spieler sieht eine Wartemeldung; über **CANCEL** kann jeder seinen bestätigten Einsatz vor Rundenstart auf sein Bankkonto zurückerhalten. Fällt die Spielerzahl unter zwei, stoppt der Countdown. Der maximale Einsatz pro Hand beträgt 10.000 $, einschließlich Verdoppeln.

Der Zehn-Sekunden-Countdown wird auf dem großen Monitor und auf allen Spielercomputern angezeigt. Beim Einlegen einer gesperrten Floppy zeigt der jeweilige Spielercomputer die verbleibende Cooldown-Zeit, auch während andere Spieler am Zug sind. Die Darstellung auf dem Hauptmonitor richtet sich nach seiner Bildschirmgröße und ist für einen 7×5-Monitor ausgelegt. Ab vier Karten werden kompakte Kartenflächen innerhalb des jeweiligen Spielerplatzes angezeigt, damit Karten und Werte nicht in den nächsten Platz ragen.

Falls die Bank bei einem Storno nicht antwortet, wird die Runde angehalten und „Refund status unknown“ angezeigt. Das Bankkonto muss dann vom Betreiber geprüft werden, bevor der Vorgang fortgesetzt wird; ein zweiter automatischer Rückzahlungsversuch findet nicht statt.

Bei der PIN-Eingabe zeigt **Games left**, wie viele Runden für die eingelegte Floppy noch übrig sind; **Total played** zeigt bei der PIN- und Einsatzeingabe ihre gespeicherte Gesamtzahl. Nach 30 angenommenen Runden wird nur diese Floppy-ID für 15 Minuten gesperrt; andere Floppys können weiterhin spielen. Beim Einlegen einer gesperrten Floppy zeigt der Spielerbildschirm die Restzeit. Die Zähler werden lokal auf dem Hauptcomputer unter `/blackjackMP/multiplayer_limits.dat` gespeichert und bleiben nach einem Neustart erhalten.
<p align="center">
  <a href="https://github.com/MavricMC/CC-BlackjackMP/releases/"><img src="https://img.shields.io/github/downloads/MavricMC/CC-BlackjackMP/total.svg" alt="GitHub All Releases"/></a>
  <a href="https://github.com/MavricMC/CC-BlackjackMP/releases/"><img src="https://img.shields.io/github/release/MavricMC/CC-BlackjackMP.svg" alt="Release"/></a>
</p>

A casino style blackjack multiplayer game for computer craft fork CC:Tweaked a minecraft mod.

# How to install.

To install this github repository in CC-Tweaked you must first run `pastebin run dgrAh4CY` to install gitGet then run `gitGet install MavricMC/CC-BlackjackMP`.


To install the mirror client on the player computers do `pastebin run vzuUKwJW`

Go Watch this [video](https://youtu.be/qBVsHSguh2Y) for how to setup the multiplayer blackjack.

Go Watch this [video](https://youtu.be/jQCn8s4qmc8) for how to setup the banking server.
