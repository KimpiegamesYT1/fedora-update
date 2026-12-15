# update

Eén commando dat alles bijwerkt op Fedora (KDE), met een overzichtelijk voortgangsscherm en een keuzemenu na afloop.

## Installeren

```bash
curl -fsSL https://raw.githubusercontent.com/KimpiegamesYT1/fedora-update/main/install.sh | bash
```

Open daarna een nieuwe terminal en typ `update`.

Het installatiescript:
- zet `update` in `~/.local/bin`
- installeert `jq` als dat ontbreekt
- haalt een oude `alias update=...` uit `~/.bashrc` (met een back-up), want die zou het script overschaduwen

Nog een keer dezelfde regel draaien = bijwerken naar de nieuwste versie.

## Wat wordt er bijgewerkt

Alleen wat er op je computer staat, de rest wordt overgeslagen:

| Stap | Hoe |
|---|---|
| Systeempakketten | `dnf upgrade --refresh` |
| Flatpak-apps | systeem en gebruiker |
| Firmware | `fwupdmgr` |
| Snap, Distrobox, pipx, fisher | als ze geïnstalleerd zijn |
| ArtCraft-launcher en apps | nieuwste RPM van GitHub, als die nieuwer is |
| Kernelmodules (Nvidia) | `akmods` |

Stappen die elkaar niet in de weg zitten draaien tegelijk; wat dnf nodig heeft komt daarna.

Tijdens het updaten gaat de laptop niet slapen. Ctrl+C stopt na de huidige stap.
Na afloop kun je kiezen: niks doen, afsluiten, herstarten of Discover openen.
Logs staan in `~/.local/state/update/`.

## Verwijderen

```bash
rm ~/.local/bin/update
```
