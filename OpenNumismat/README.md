# 🪙 OpenNumismat PowerShell Module

![PowerShell 5.1+](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?logo=powershell&logoColor=white)
![Module version](https://img.shields.io/badge/module-1.7.0-2ea44f)
![Numismatics](https://img.shields.io/badge/made_for-coin_collectors-d4a017)

Explore your **Open Numismat** collection from PowerShell. Search coins by country, title, grade, mint, year, or series; check the completeness of popular U.S. quarter programs; and look up grading references and live numismatic-related information.

## ✨ Features

- 🔎 Search an Open Numismat JSON export by common coin fields
- 📊 Review grade distributions and U.S. quarter collection progress
- 🎲 Pick three random coins from your collection
- 🏅 Browse grading references and example grade images
- 📰 Fetch the latest CoinWeek feed
- 💰 Request current gold, silver, or copper spot prices in USD

## 📋 Requirements

- PowerShell 5.1 or later
- An Open Numismat collection exported as JSON for collection search and reports
- Internet access for CoinWeek news, metal prices, and the optional grading-data dependency

`Get-GradeInformation` uses the `powershell-yaml` module. If it is not installed, the command attempts to install it for the current user.

## 🚀 Get started

### Import the module

From this directory, import the manifest:

```powershell
Import-Module .\OpenNumismat.psd1
```

### Connect your collection

Set the path to your Open Numismat JSON export. The module stores it in `$global:JsonCoins`, so subsequent collection commands in the same PowerShell session use that file:

```powershell
$global:JsonCoins = 'C:\Users\you\Documents\coin-collection.json'
Test-JSONConnection
```

If `$global:JsonCoins` is not set, collection commands call `Test-JSONConnection` and prompt for the file path. The file should be an Open Numismat JSON export with coin records under a `coins` property.

### Try a search

```powershell
Get-TitleSearch -TitleSearch 'Yellowstone National Park'
Get-CountryByName -Name 'United States'
Get-Grade -Grade '65'
```

## 🧭 Commands

### Search and explore your collection

| Command | Example | What it does |
| --- | --- | --- |
| `Get-CountryByName` | `Get-CountryByName -Name 'United States'` | Finds coins from a country. |
| `Get-CountryByLetter` | `Get-CountryByLetter -Letter U` | Finds coins whose country starts with a letter. |
| `Get-TitleSearch` | `Get-TitleSearch -TitleSearch 'Yellowstone'` | Searches coin titles. |
| `Get-SeriesSearch` | `Get-SeriesSearch -SeriesSearch 'America the Beautiful'` | Searches series names. |
| `Get-MintSearch` | `Get-MintSearch -Search 'San Francisco'` | Searches mint information. |
| `Get-MintYearSearch` | `Get-MintYearSearch -YearSearch '1999'` | Searches coin years. |
| `Get-MintYear` | `Get-MintYear -Descending $true` | Lists coins ordered by year; optionally sorts newest first. |
| `Get-Grade` | `Get-Grade -Grade '65'` | Finds coins by grade. |
| `Get-ThreeRandomCoins` | `Get-ThreeRandomCoins` | Selects three random coins. |

`Get-Grade` accepts the supported Sheldon-scale grade values from `01` through `70` (including the standard intermediate values), plus `Ungradable`. `Get-CountryByLetter` accepts a single letter from A to Z.

### Collection reports

| Command | Report |
| --- | --- |
| `Get-GradeReport` | Percentage of the collection represented by each supported grade. |
| `Get-USStatesQuartersReport` | State quarters collection progress. |
| `Get-USDCAndTerritoriesQuartersReport` | District of Columbia and U.S. Territories quarters progress. |
| `Get-USAmericaBeautifulQuartersReport` | America the Beautiful quarters progress. |
| `Get-USAmericanWomenQuartersReport` | American Women quarters progress. |
| `Get-USSemiquincentennialQuartersReport` | Semiquincentennial quarters progress. |

Run a report by calling its command after setting the JSON path:

```powershell
Get-USStatesQuartersReport
Get-GradeReport
```

### Grading references

```powershell
Get-GradeInformation -Grade '65'
Get-GradeInformation -Grade All
Get-GradeInformation -Grade Info

Get-GradeImageExample -Grade '65'
```

`Get-GradeInformation` retrieves a single grade, all grade entries, or reference links. `Get-GradeImageExample` opens the bundled example image for the selected grade in your default image viewer.

### Live information

```powershell
Get-CoinWeekNewsFeed
Get-MetalPriceSpot -Metal Gold
Get-MetalPriceSpot -Metal Silver
Get-MetalPriceSpot -Metal Copper
```

These commands require an internet connection. Metal prices are requested from the GoldPrice API and are returned in USD.

## 🛠️ Troubleshooting

- **A collection command prompts for a file:** Set `$global:JsonCoins` to the full path of your Open Numismat JSON export.
- **A command returns no collection results:** Confirm that the path points to a valid export and that it contains coin data under `coins`.
- **A grading reference command cannot load YAML:** Install the dependency manually with `Install-Module powershell-yaml -Scope CurrentUser`, then retry.
- **Live information is unavailable:** Check your internet connection and try again later; these commands depend on external services.

## 🔗 Project links

- [OpenNumismat module source](https://github.com/ITNinja01/PowerShell/tree/main/OpenNumismat)
- [Open Numismat](https://github.com/OpenNumismat/open-numismat)
- [GoldPrice API documentation](https://goldprice.dev/docs/api-reference)
