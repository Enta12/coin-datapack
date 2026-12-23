# Coins — Minecraft Datapack

Simple currency: **portrait coins** (`gold_nugget` / `iron_nugget` / `copper_ingot` + `custom_data`), multiple portraits supported.

**Version:** Java Edition **26.4** (`max_format` **129.0**; `min_format` stays 88 so older worlds still load)

---

## Installation

1. Copy this folder into the world's or server's `datapacks/` folder.
2. Run `/reload` or restart the world.
3. Verify with `/datapack list`.

---

## Usage

| Action | Command |
|--------|---------|
| Give coins | `/function coins:give {count:10,portrait:"Yasuu19",type:"gold"}` |
| Give iron coins | `/function coins:give {count:10,portrait:"FroggEater",type:"iron"}` |
| Give copper coins | `/function coins:give {count:10,portrait:"DwayneThePhoque",type:"copper"}` |
| Add a winner (again: +1 win) | `/function coins:winner {portrait:"Name"}` |
| Set a winner's weight | `/function coins:winner_weight {portrait:"Name",value:3}` |
| Draw netherite coins | `/function coins:draw {count:5}` |
| Help | `/function coins:help` |

**Parameters:** `count`, `portrait` (`Yasuu19` | `DwayneThePhoque` | `FroggEater`), `type` (`gold` | `iron` | `copper`).

**Draw weights:** `coins:draw` picks faces from the winner list in proportion to each winner's weight (`coins:weights`, 1 when unset). Registering an existing winner again adds 1, so more wins means more of their coins. Within a cycle a face is not repeated more than its weight, then the pool refills. A weight of 0 leaves a winner out.

Identification: `minecraft:custom_data` → `{ coins: 1b, type: "gold"|"iron"|"copper", portrait: "..." }`.

Resource pack models: `item_model` → e.g. `coins:coin_yasuu19_gold`, `coins:coin_froggeater_iron`, `coins:coin_dwaynethephoque_copper`

---

## Bank (fixed supply)

Coins are never created outside `coins:issue`. A coin kind is a portrait plus a type (copper stages, iron, gold, diamond). Netherite coins and `coins:draw` are separate and untouched.

| Action | Command |
|--------|---------|
| Tell admins a session ended | `/function coins:session_end {portrait:"Winner"}` |
| Issue a kind (50 gold of value) | `/function coins:issue {portrait:"Winner",type:"gold"}` |
| Remove a teller | `/kill @e[tag=coins.teller,distance=..3]` |
| Place a teller | `/function coins:teller/place` |
| Open the version bonus | `/function coins:bonus/open` |
| Register old coins | `/function coins:adopt {portrait:"Winner",type:"gold",supply:50}` (supply = how many exist in the world; run again to add more) |
| Supply check | `/function coins:audit` |

- **Issue:** the supply is `config.mint.total / value of the type`. `config.mint.server` of that value goes to the vault, the rest goes to the admin running the command. A kind can only be issued once.
- **Vault and accounts:** `coins:bank` storage holds `kinds` (supply, vault), `config` and `log`. Each player has ONE balance in copper value, the scoreboard `coins.bal` (1 copper = 1, iron = 10, gold = 100, diamond = 1000, set in `config.values`). Depositing a coin puts it in the vault and adds its value to the balance. Withdrawing a coin of any type costs its value from the balance and gives coins from whichever portraits the vault holds, so 1 gold of balance can come out as 100 copper coins. When a payout (withdrawal, gift, admin counter) can come from several portraits of the same type, the portraits are mixed: they are drawn by chance, weighted by stock (a portrait with 100 coins in the vault is chosen about ten times more often than one with 10), and the rounds repeat until the amount is paid. The bank works like a real one (fractional reserve): balances are promises, a player can withdraw only while the vault holds the coins. Old per-type accounts (`coins.a.<type>`) are converted once on load.
- **Teller:** one non-moving copper golem (random oxidation stage, waxed, nothing in its hands, no name) with an invisible click zone. Right-click opens one window with everything: put all my inventory coins in my account, withdraw by coin type (take 1, take 10 or all you can), the welcome gift and the version bonus (each only while the player can still get it), and for admins the admin section, which also has giving coins to the server (some or all of the inventory). Windows stay open when you click a button. Buttons use `/trigger coins.act`. Old role tellers: remove them with `/kill @e[tag=coins.teller,distance=..3]` and place new ones.
- **Admin section:** admins (tag `coins.admin`) get an extra button in the teller window: build an amount with buttons (+1, +10, +100, +1000, reset) and click WITHDRAW. It pays exactly that copper value from the vault, biggest coins first, or nothing if the stock cannot make it. Logged in `coins:bank log`.
- **Welcome gift:** `config.gift` coins from the vault, once per player. Scoreboard `coins.gift`: 1 = received, 2 = blocked. It can be set by name for offline players.
- **Bonus:** each `coins:bonus/open` lets every player claim once. The highest tier in `config.tiers` (ascending by `min`, in copper value of the balance) adds its coins, in value, to the balance. The vault must hold that many coins of the tier type.
- **Admins:** tag `coins.admin` receives the session message.
- **Settings:** edit `coins:bank config` (the Copper Panel does this).

---

## Spyglass (Cursor / VS Code)

Configured for [Datapack Helper Plus](https://marketplace.visualstudio.com/items?itemName=SPGoding.datapack-language-server): open this folder at the root. See [spyglassmc.com](https://spyglassmc.com/).

---

## Resource pack

A ready-to-use pack may live next to the datapack: **`../coins-resourcepack/`**.

Portrait-specific models (e.g. `coin_yasuu19_gold`, `coin_dwaynethephoque_gold`, `coin_dwaynethephoque_copper`, `coin_froggeater_iron`) belong in the resource pack under `assets/coins/`.

Without the pack: vanilla nugget/ingot appearance + custom name/lore. Copper coins use `type:"copper"` (unoxidized).

Guide: [Datapack Wiki — Custom items](https://datapack.wiki/guide/adding-new-features/custom-items/models)

---

## Structure

```
data/coins/function/
├── give.mcfunction    # macro: give portrait coins
└── help.mcfunction
data/minecraft/tags/function/load.json  # references coins:load when added
```
