# Coins — Minecraft Datapack

Simple currency: **portrait coins** (`gold_nugget` / `iron_nugget` / `copper_ingot` + `custom_data`), multiple portraits supported.

**Version:** Java Edition **1.21+** (`pack_format` **101**)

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
| Place a teller | `/function coins:teller/place {role:"account"}` (`deposit`, `withdraw`, `exchange`, `donate`, `gift`, `bonus`, `admin`) |
| Open the version bonus | `/function coins:bonus/open` |
| Supply check | `/function coins:audit` |

- **Issue:** the supply is `config.mint.total / value of the type`. `config.mint.server` of that value goes to the vault, the rest goes to the admin running the command. A kind can only be issued once.
- **Vault and accounts:** `coins:bank` storage holds `kinds` (supply, vault, deposits), `config` and `log`. Each player balance is a scoreboard objective `coins.b.<portrait>_<type>`. Accounts are claims on the vault, so free stock is `vault - deposits`.
- **Tellers:** 7 non-moving copper golems, each with its own job. Right-click opens a window (or acts directly). Every teller has an invisible click zone and no name above it. A golem has 4 oxidation stages, so tellers also hold an item:

| Teller | Oxidation | Holds | Does |
|--------|-----------|-------|------|
| `deposit` | unaffected | chest | deposit coins into your account |
| `withdraw` | exposed | ender chest | withdraw coins from your account |
| `exchange` | weathered | emerald | swap coins at equal value with the vault stock |
| `donate` | oxidized | cake | give coins to the server, or all your coins |
| `gift` | unaffected | poppy | welcome gift, once |
| `bonus` | exposed | golden apple | claim the version bonus |
| `admin` | weathered | nether star | admins withdraw an exact amount from the server stock |
- **Admin teller:** admins (tag `coins.admin`) right-click and a window opens: build an amount with buttons (+1, +10, +100, +1000, reset) and click WITHDRAW. It pays exactly that copper value from the free stock, biggest coins first, or nothing if the stock cannot make it. Logged in `coins:bank log`.
- **Welcome gift:** `config.gift` coins from the vault, once per player. Scoreboard `coins.gift`: 1 = received, 2 = blocked. It can be set by name for offline players.
- **Bonus:** each `coins:bonus/open` lets every player claim once. The highest tier in `config.tiers` (ascending by `min`, in copper value) pays coins of a random kind of its type into the account, from free vault stock.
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
