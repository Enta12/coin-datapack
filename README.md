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
| Help | `/function coins:help` |

**Parameters:** `count`, `portrait` (`Yasuu19` | `DwayneThePhoque` | `FroggEater`), `type` (`gold` | `iron` | `copper`).

Identification: `minecraft:custom_data` → `{ coins: 1b, type: "gold"|"iron"|"copper", portrait: "..." }`.

Resource pack models: `item_model` → e.g. `coins:coin_yasuu19_gold`, `coins:coin_froggeater_iron`, `coins:coin_dwaynethephoque_copper`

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
