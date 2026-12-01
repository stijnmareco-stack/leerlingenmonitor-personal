# Leerlingenmonitor 3.0 Personal Edition

Nieuwe, lege installatie. Gebruik uitsluitend een eigen Cloudflare-account en nieuwe D1-database; nooit de bestaande database van een collega. De school moet de verwerking van leerlinggegevens goedkeuren.

## Installatie via CMD (fallback, nog niet live getest)
1. Installeer Node.js LTS, open deze map in CMD, voer `npm install` en `npx wrangler login` uit.
2. Voer `npx wrangler d1 create leerlingenmonitor` uit. Voeg de teruggegeven database_id toe onder [[d1_databases]] in wrangler.toml. Kies bij een bestaande database een nieuwe unieke naam en pas database_name aan.
3. Voer `npx wrangler d1 migrations apply leerlingenmonitor --remote` uit (pas de naam aan indien nodig).
4. Maak een willekeurige installatiecode van minimaal 24 tekens (bij voorkeur 32 willekeurige bytes). Bewaar die in een wachtwoordmanager. Voer `npx wrangler secret put SETUP_KEY` uit en plak de code wanneer gevraagd. Bevestig indien Wrangler vraagt de Worker aan te maken.
5. Voer `npx wrangler deploy` uit. Open de URL en voltooi de configuratie met de installatiecode. Kies unieke wachtwoorden van minstens 15 tekens. Deel de installatiecode niet.
6. Test aanmelden, beide accounts indien van toepassing, synchronisatie en alle kolomtypes met fictieve gegevens. Verwijder daarna de installatiecode via `npx wrangler secret delete SETUP_KEY`.

## Installatie via GitHub / Cloudflare dashboard (voorbereid, niet live getest)

[![Deploy to Cloudflare](https://deploy.workers.cloudflare.com/button)](https://deploy.workers.cloudflare.com/?url=https://github.com/stijnmareco-stack/leerlingenmonitor-personal)

**Gebruik de knop pas nadat de repository openbaar is gemaakt.** Kies een eigen Cloudflare-account en een nieuwe, unieke Worker- en databasenaam. Controleer dat het deploy-commando `npm run deploy` is en vul een unieke geheime SETUP_KEY in. Gebruik nooit de bestaande schoolomgeving. Test uitsluitend met fictieve leerlingen totdat de school toestemming heeft gegeven.
Publiceer de inhoud van deze map in een nieuwe repository zonder persoonlijke gegevens of geheimen. Gebruik de Cloudflare Workers importfunctie of de Deploy to Cloudflare-link voor de repository (https://deploy.workers.cloudflare.com/?url=https://github.com/EIGENAAR/REPOSITORY). Configureer de D1-binding DB naar een nieuwe database, voer de initiële migratie uit via Wrangler of schema.sql via D1 en stel SETUP_KEY in als runtime secret. Controleer dat de database en Worker bij het eigen account horen. Automatische provisioning en migratie via de knop zijn niet geverifieerd; de CMD-route is de fallback.

## Updates
Maak eerst een D1-export/reservekopie. Neem nieuwe broncode over, behoud eigen wrangler-configuratie en runtime secrets. Voer eventuele nieuwe genummerde migraties uit vóór deploy. Gebruik nooit reset of een andere database-ID. Bij Git-integratie kan een push automatisch deployen; plan migraties vóór die deploy. Er is nog geen online versiecontrole: daarvoor is een gepubliceerde releasebron nodig.

## Beperkingen
Lokale syntax- en SQL-controle, geen live Cloudflare-test. PBKDF2 bij installatie, login en wachtwoordwijziging kan de gratis CPU-limiet raken; normaal pollen gebruikt sessietokens. Schoolnaam/logo en co-teaching worden bij eerste installatie ingesteld; geen latere beheerinterface voor deze instellingen. Solo poll 30 s, co-teaching 5 s; achtergrondtabblad pauzeert. Thema's blijven gedeeld tussen de eigen klassen zoals in 2.14.
