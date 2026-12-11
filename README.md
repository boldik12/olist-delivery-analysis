# Olist: Kolik stojí pozdní doručení?

> Jak pozdní doručení ovlivňuje hodnocení a opakované nákupy, a kde (region, kategorie, prodejce) je problém největší?

**Stav:** rozpracováno

## Data
[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (Kaggle), bez tabulky geolocation.
CSV soubory nejsou součástí repozitáře. Stáhněte je z Kaggle do složky `data/`.

## Nástroje
MySQL 8 → Power BI Desktop

## Struktura
```
data/       CSV z Kaggle (není v gitu)
sql/        schéma, načtení, kontroly kvality, analýzy
powerbi/    .pbix report
docs/       poznámky ke kvalitě dat
```

## Hlavní zjištění
_Doplním._

## Jak spustit
1. Stáhnout data do `data/`
2. Spustit `sql/01_schema.sql` → `02_load.sql` → `03_data_quality.sql`
3. Otevřít report v `powerbi/`
