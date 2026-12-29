# Přehled rankingu závodníků

Závody v orientačním běhu z [ORISu](https://oris.ceskyorientak.cz/) a jejich přihlášení seřazení podle rankingu.
Běží na [o-tools.rouman.eu/ranking](https://o-tools.rouman.eu/ranking/).

## Jak to funguje

- `api/events.php` vrací závody za měsíc zpět a dopředu, nebo za jeden měsíc (`?month=2026-09`). Údaje z ORISu ukládá do databáze.
- `api/event_ranking.php?event_id=…` vrací přihlášené v rankingových kategoriích spolu s jejich rankingem.
- Použije se poslední ranking, který ORIS vydal k rozhodnému datu závodu. Když závod rozhodné datum nemá, bere se den před prvním termínem přihlášek, případně před závodem.
- Chybějící ranking se stáhne sám, nic se neimportuje ručně.

## Spuštění

Potřebujete PHP 8.1+ s `pdo_mysql`, `curl` a `mbstring` a databázi MySQL nebo MariaDB.

1. Vytvořte tabulky ze souboru `schema.sql`.
2. Zkopírujte `config/db.example.php` jako `config/db.php` a doplňte přihlášení k databázi.
3. Spusťte `php -S localhost:8000`.

## Nasazení

Každá změna ve větvi `main` se přes GitHub Actions nahraje na hosting. Repozitář k tomu potřebuje secrety `FTP_SERVER`, `FTP_USERNAME`, `FTP_PASSWORD`, `FTP_SERVER_DIR`, `DB_USER` a `DB_PASS`. Adresa a název databáze jsou v `.github/workflows/deploy.yml`.

## Změny

Co kdy přibylo, je v [CHANGELOG.md](CHANGELOG.md).

## Licence

[MIT](LICENSE). Data o závodech a rankingu patří ORISu.
