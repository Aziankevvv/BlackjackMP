# CC Blackjack Multiplayer

## Vier Spieler einrichten

Auf dem Hauptcomputer `gamefix.lua`, `setup-four-players.lua` und `blackjackMP/cards.lua` installieren. Das Einrichtungsprogramm mit `setup-four-players` starten und dieselbe Diskette nacheinander in die vier Laufwerke von links nach rechts einlegen. Die Zuordnung wird unter `blackjackMP/drives.cfg` gespeichert. Nach einem Umbau das Einrichtungsprogramm erneut ausführen.

Die Mirror-Kanäle von links nach rechts sind **10, 40, 20, 30**. Damit behalten die drei bisherigen Spieler ihre bisherigen Kanäle. Für den neuen zweiten Platz kann `mirror-player-4.lua` als `startup.lua` verwendet werden; die Dateien `logo.nfp`, `card.nfp` und `cardBack.nfp` müssen auf diesem Spielercomputer im Hauptverzeichnis liegen. Sein Modem ist standardmäßig `bottom`. Direkt angeschlossene Speaker werden automatisch erkannt. Wenn der Speaker über das Kabelnetz angeschlossen ist, spielt der Mirror-Client bei der ersten Einrichtung der Reihe nach Töne ab: Am Computer `y` eingeben, wenn der Ton am neuen Platz zu hören ist, sonst `n`. Die Auswahl wird in `blackjack-mirror-speaker.cfg` gespeichert.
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
