# Silver Tables

**Kingdom Come Deliverance II** · v1.1.0-beta.1 · 1.4-13499 • English

[**Download this release**](../../releases/tag/v1.1.0-beta.1) · [Latest downloads](../../releases) · [Change history](CHANGELOG.md) · [Report an issue](../../issues/new/choose)

**Experimental prerelease**

Play ten scheduled opponents across eight tavern venues for 500, 1,000, 2,500 or 5,000 groschen. Add purse refills, weighted sets and badges for both seats.

## First steps in the game

Use the no-badge option for the four 4,000-point games. The challenger needs funds. See Tavern-guide.txt for hours and top bets. Try Severin at the Emperor Charles around 20:00.

Open the included guides locally after extracting the ZIP. [Tavern guide](assets/Tavern-guide.txt)

## Before installing

- **Target build** — 1.4-13499 • English
- **Requirements** — Native KCD II PAKs rebuilt from your game at install time. Default load order required. Setup uses [Python 3.10 or newer](https://www.python.org/downloads/). No Python packages are needed.
- **Saves** — Try a duplicate existing save. Money, badges and inventory changes can persist. Make a separate manual save before changing mods.
- **Multiplayer** — Single-player game.
- **Conflicts** — Overrides dice boards, schedules, dialogue and AI tables. Remove The Dicer’s Guild before any change and reinstall it afterwards with Silver Tables 1.1.0. Automatic checks cannot detect every gameplay conflict.

## Windows

1. Close the game. Under Releases → Assets download **Silver-Tables-v1.1.0-beta.1.zip** and choose Extract All. Keep the entire extracted folder together outside the game.
2. Double-click `Install.cmd`. If Python is missing, the launcher can offer a per-user installation through Windows Package Manager.
3. Check that setup reports success. If asked to choose an installation, select the game folder containing `Bin/Win64MasterMasterSteamPGO/KingdomCome.exe`. Drag that folder onto the installer to specify it directly.

To check the download in PowerShell use `Get-FileHash ".\Silver-Tables-v1.1.0-beta.1.zip" -Algorithm SHA256`. Compare the full digest with the accompanying .sha256 file.

### Linux and macOS

Linux via Proton is experimental. Use the Windows game build and supply the game directory from Steam → Manage → Browse local files. This distribution does not target native Linux or macOS.

From the extracted folder run `sh ./Install.sh "/full/path/to/target"`. Remove with `sh ./Uninstall.sh "/full/path/to/target"` or add `--purge-config` to delete personal settings. Use Python 3.10 or later and close the game first.

## Customize

Edit `config/settings.json` before the first installation. On subsequent runs the saved copy at `~/.game-mod-settings/silver/settings.json` takes priority. The tilde means your user folder. Edit that file while the game is closed and run setup again. To apply a new configuration explicitly, run `.\Install.cmd --config ".\config\settings.json"` from PowerShell. Use JSON values and double quotes for text. Invalid values cancel setup. Switch a feature off with `false` where offered. Guides show default values.

| Setting | Default | Allowed | Effect |
|---|---|---|---|
| `purses` | `true` | true, false | Top up short purses at runtime. |
| `badges` | `true` | true, false | Replenish tin, silver and gold badges for both players. |
| `dice` | `true` | true, false | Replenish weighted dice at runtime. |
| `spawnSets` | `true` | true, false | Add weighted sets to inventory presets at spawn. Turn off with dice to disable both paths. |

## Upgrade or remove

Extract a new release to a fresh folder. Close the game and run the new installer. Backups of replaced versions go in `.mod-backups` under the selected folder. Removal moves the verified mod there. Existing untracked copies and edited files block replacement. If migrating from a personal build with no receipt, move that mod outside the game first and transfer settings manually. Keep unknown files and other mods intact.

Close the game and double-click `Uninstall.cmd` or run `.\Uninstall.cmd`. To remove personal settings too, run `.\Uninstall.cmd --purge-config`. Any separate loaders, backups and saved progress stay in place. Use a pre-mod save for rollback.

## Known issues and testing

NPCs can be interrupted. Starting a fresh game may refresh old inventories. The engine picks dice from available items.

Offline checks include source and configuration validation, ZIP verification, and installation and removal in an isolated Windows test folder. Patched members were checked against expected SHA-256 values from build 1.4. No live game or multiplayer test was performed for this repack.

**Next test** — Verify both regions, wallets and badge challenges on fresh and existing saves.

## Troubleshooting

- If setup cannot find the game, run it once and close it. Select the game folder containing `Bin/Win64MasterMasterSteamPGO/KingdomCome.exe`.
- If verification fails, extract a fresh matching release. Check for duplicates, competing mods and a changed game build.
- If the feature is missing, check that the game loaded the mod and its dependencies. Use a temporary save to isolate conflicts.
- [Submit a bug report](../../issues/new/choose) with version, load order, expected behavior and steps to reproduce. Redact personal paths and account details.

## Credits and source

Created with AI assistance. Original code is MIT licensed. The code license excludes artwork, audio, game content, trademarks and third-party tools. Included original media is supplied for use with this mod. Assets referenced by game ID come from the player’s installation. [Game community](https://steamcommunity.com/app/1771300/discussions/) · [License](LICENSE)

From a source checkout run `python -B -m unittest discover -s tests` and `python scripts/pack.py v1.1.0-beta.1`. The ZIP and checksum appear in `dist`. Install from the player ZIP for generated content. See [maintenance notes](MAINTAINING.md).
