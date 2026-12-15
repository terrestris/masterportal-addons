# Masterportal Addons

Dieses Repository enthält Addons für das aktuelle stabile [Masterportal](https://gitlab.opencode.de/lgvhh/urban-data-solutions/masterportal), entwickelt von [terrestris](https://terrestris.de).
Wir haben zudem mehrere weitere Addons entwickelt, um Layout, Design (z.B. Icon-Bibliothek), Startseite und Detailsuche anzupassen. Bei Fragen hierzu können Sie uns gerne unter sales@terrestris.de kontaktieren.

## Installation

Bitte lesen Sie die `README`- oder `doc`-Dateien im jeweiligen Addon-Ordner.

## Übersicht

| Addon-Name | Beschreibung | Kompatibilität | Demo |
| --- | --- | --- | --- |
| Data Narrator¹     | Addon zur Integration der Data Narrator Platform: Story dashboard, story editor, step editor, playback mode, layer selection, Integration von GeoJSON und 3D Daten. | v3.15.x (LTS)  |  tba |
| embedit² | Integriert den voll anpassbaren formbasierten Geo-Editor zum Erstellen/Aktualisieren/Löschen Ihrer Daten. | v3.15.x (LTS) | [terrestris Masterportal](https://masterportal.terrestris.de) |
| exporter | Exportiert WFS- und Vektorschichten in gängige Geodatenformate. | v3.27.x (LTS) | [terrestris Masterportal](https://masterportal.terrestris.de) |
| importer | Importiert gängige Geodatenformate und OGC-Dienste. | v3.27.x (LTS) | [terrestris Masterportal](https://masterportal.terrestris.de) |
| iconTheme | Benutzerdefiniertes GFI-Theme mit Icon-Darstellung für ausgewählte Attribute und optionalen zusätzlichen Links. | v3.27.x (LTS) | [Meckenheim Geoportal](https://geoportal.meckenheim.de) |
| simpleLineChart | Rendert Datenpunkte auf einer einfachen chart.js-Komponente. | v3.27.x (LTS) | [FOSSGIS WS](https://github.com/terrestris/masterportal-ws) |
| tourGuide | Dieses Addon ermöglicht eine angepasste Tour durch das Masterportal. Elemente können hervorgehoben und mit Beschreibungen sowie Grafiken versehen werden. Technisch gesehen ist es im Wesentlichen ein Wrapper für [intro.js](https://introjs.com/) mit kleinen Anpassungen, um es an das Masterportal-Design anzupassen. | v3.27.x (LTS) | [Meckenheim Geoportal](https://geoportal.meckenheim.de) |

¹ Code Repository: https://github.com/citysciencelab/cut-dana-platform-addon
² Code Repository: https://github.com/formcapture/masterportal-addons

## Tests

### E2E

Die E2E-Tests laufen automatisch bei Pull Requests gegen `main`. CI und lokale Läufe nutzen dasselbe Docker-Setup ([compose.e2e.yml](compose.e2e.yml), [test/e2e/Dockerfile](test/e2e/Dockerfile)): Es baut das Masterportal mit allen Addons und startet Playwright in einem Container. Voraussetzung: Docker mit Compose v2.

```bash
npm run test:e2e:docker                       # alle Addons bauen und testen, Reports in playwright-report/<addon>/
ADDONS=exporter npm run test:e2e:docker       # nur einzelne Addons testen (mit Leerzeichen getrennt), gebaut werden immer alle

# Debugging auf dem Host (Playwright UI) gegen das gebaute Portal unter http://localhost:8080/e2e/
docker compose -f compose.e2e.yml up --build portal
npm ci && npx playwright install chromium
ADDON_NAME=exporter npx playwright test --ui
```

Standardmäßig wird gegen das aktuelle LTS getestet. Lokal lässt sich die Version mit `MASTERPORTAL_TAG=v3.x.y` in einer `.env` im Repo-Root überschreiben (wird nicht eingecheckt, Docker Compose liest sie ein), in der CI über die Repository-Variable `MASTERPORTAL_TAG` (Settings → Secrets and variables → Actions → Variables). Die gebauten Addons stehen in `test/e2e/config/addonsConf.json`.
