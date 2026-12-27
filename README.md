# ⚡ PowerShell Projects & Scripts

![PowerShell](https://img.shields.io/badge/PowerShell-scripts-5391FE?logo=powershell&logoColor=white)
![Repository](https://img.shields.io/badge/type-personal%20toolbox-2ea44f)

A collection of PowerShell projects, utilities, experiments, and just-for-fun scripts. Browse by topic, adapt a tool for your workflow, or use the examples to learn how PowerShell can help with everyday tasks and administration.

> **This is a toolbox, not a single application.** Most scripts are independent, and their prerequisites and behavior can differ.

## 🗺️ What's inside

### 🧰 Administration & identity

- [Active Directory Tools](<./Active Directory Tools/>) — account, group, department, password, and reporting utilities.
- [Exchange](./Exchange/) — mailbox and mail-contact administration scripts.
- [Microsoft Graph tools](<./Microsoft Grapth Tools/>) — scripts for user groups and reporting relationships.

### 🌐 Networking & diagnostics

- [DNS Resolver](<./DNS Resolver/>) — resolve DNS records from a supplied list.
- [IP Scanner](<./IP Scanner/>) — check connectivity for addresses in a list.
- [File Hash Tools](<./File Hash Tools/>) — compare or verify file hashes.
- `Find_Directory_Size.ps1` — inspect directory sizes.

### 📦 Data, APIs & specialized tools

- [OpenNumismat](./OpenNumismat/README.md) — search a coin collection and generate collector reports.
- [Bible API](./Bible_API/) — retrieve selected passages and random verses.
- [On Target Living](<./On Target Living/>) — look up food information from the included data file.
- [Sales Tax](<./Sales Tax/>) — estimate a state's sales tax using location information.
- [Informational](./Informational/) — reference notes and cheat sheets.

### 🧮 Everyday utilities

Standalone scripts at the repository root include:

| Topic | Scripts |
| --- | --- |
| Calculators & conversions | `BMI_Calc.ps1`, `Bowling_Scores.ps1`, `Covert_Temperature_Type.ps1`, `Tip_Calc.ps1`, `Weight_Change_Percentage.ps1`, `Numbers2Words.ps1` |
| Dates, time & progress | `Day_of_Week.ps1`, `Find_Military_Time.ps1`, `Christmas_Countdown.ps1`, `Percent_Windows10_to_11_Done.ps1` |
| Files & Windows | `Create_Symbolic_Link.ps1`, `Copying_User_Data.ps1`, `Picture_New_Year_Folder.ps1`, `Update_PS_Help.ps1`, `TRON.ps1` |
| Git & modules | `Git_Local_Removal.ps1`, `Copy_Module_Testing.ps1` |

### 🎲 Games & experiments

- [Magic 8 Ball](<./Magic 8 Ball/>)
- [Duke Nukem Quotes](<./Duke Nukem Quotes/>)
- `Dice.ps1`, `DnD_Dice.ps1`, `Rock_Paper_Scissors.ps1`, `Rock_Paper_Scissors_Lizard_Spock.ps1`, and `Zero.ps1`
- `67.ps1`, `Having_A_Bad_Day.ps1`, and other small experiments

## 🚀 Getting started

1. Clone or download the repository.
2. Open PowerShell in the repository directory.
3. Pick a script or project folder and read its comments or help before running it.

```powershell
Get-Content .\Dice.ps1
.\Dice.ps1
```

Some scripts are interactive; others expect parameters, companion CSV/YAML files, or a particular working directory. Check each script's help and source for its own usage instructions.

For example, the [OpenNumismat module README](./OpenNumismat/README.md) has its own import and configuration instructions.

## 🧩 Requirements vary by script

The repository does not have one shared dependency set. Depending on the script, you may need:

- Windows PowerShell, PowerShell 7+, or a specific operating system
- Network access or an external API
- A companion file such as a CSV or YAML data file
- Administrative permissions or a PowerShell module such as Active Directory, Exchange, or Microsoft Graph

Check the script's comment-based help and any project-specific README first. For example, `Numbers2Words.ps1` documents its PowerShell 7 requirement, while the OpenNumismat module documents its own PowerShell and data requirements.

## ⚠️ Use with care

These are personal projects and learning examples, not a uniform, production-tested toolkit. Review a script and its inputs before running it, especially when it:

- Changes accounts, group membership, passwords, mailboxes, or other directory data
- Deletes files, stops processes or services, or performs system maintenance
- Uses elevated permissions or accesses private organizational data

Test administrative or system-changing scripts in a safe environment first. Never put passwords, tokens, or real personal data into source files or public commits.

## 📄 License

See the [`LICENSE`](./LICENSE) file for repository license information.

## 🔗 Project

[View the repository on GitHub](https://github.com/ITNinja01/PowerShell)
