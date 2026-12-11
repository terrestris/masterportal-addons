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

Die E2E-Tests laufen automatisch bei Pull Requests gegen `main` und lokal mit denselben Schritten (Node.js >= 22.19):

```bash
npm ci
npx playwright install chromium
npm run test:e2e:setup                # klont das Masterportal-LTS nach .masterportal/ und baut es mit allen Addons
npm run test:e2e:all                  # alle Addons
ADDON_NAME=exporter npm run test:e2e  # ein einzelnes Addon
```

Standardmäßig wird gegen das aktuelle LTS getestet. Lokal lässt sich die Version mit `MASTERPORTAL_TAG=v3.x.y` in einer `.env` im Repo-Root überschreiben (wird nicht eingecheckt), in der CI über die Repository-Variable `MASTERPORTAL_TAG` (Settings → Secrets and variables → Actions → Variables). Die getesteten Addons stehen in `test/e2e/config/addonsConf.json`. Nach Änderungen am Addon-Code `npm run test:e2e:setup` erneut ausführen.
