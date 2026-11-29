# Modrinth: Minted Coins 2.0

## Short description

A currency nobody can counterfeit: banks, mints that strike coins from metal, exchange offices and player shops. 100% vanilla.

## Long description

**A currency nobody can counterfeit.**

No recipe produces coins: they are struck by **mints**, merchants that the server's operators place in the world. Players bring gold, copper, iron or diamonds and get coins in return. Every coin carries the name of the bank that struck it, which an anvil can't fake.

## ✨ Features

### 🏦 Banks and mints

- A **bank** is a currency: it sets the names of its four coins (gold, copper, iron, diamond), how many it strikes per ingot or diamond (0 to 9), small change and the conversion order.
- A bank can have **any number of mints**, anywhere in the world. They all strike the same coins and take back each other's. Edit the bank and every mint follows.
- Each mint picks its **families of trades**:
  - **Strike**: 1 gold ingot → 8 gold coins, 1 diamond → 8 diamond coins…
  - **Small change**: 1 coin ↔ 8 small coins.
  - **Conversion**: 64 copper coins ↔ 1 iron coin, 64 iron ↔ 1 gold, 64 gold ↔ 1 diamond.
  - **Buyback**: coins → ingots or diamonds, at the bank's rate.
  - **Purse**: 1 leather + 1 string.
  - **Shop licence**.
- Each mint stands behind its **counter**, with a coin press, scales and stacks of coins.

### ⇄ Exchange offices

Every civilization can have its own money. An **exchange office** changes the coins of other banks for coins of its own bank, and back, metal for metal. It keeps a commission that you set: 10 coins for 9 by default.

### 🛒 Player shops

- Buy a **licence** from a mint, then use it while looking at a chest or barrel.
- A merchant opens shop on the container, a sign floats above it, and you get the **shop key**.
- The container becomes the stock: only the key holder can open it.
- Click the sign to add up to **12 offers**: the goods go in your main hand, the price in coins in your off hand. Each offer can sell or buy.
- Trades run out with the stock and follow it within a second.
- The key is an item: give it away and you give the shop.

### 👛 Purse

A bundle **without any limit**, for the coins of its bank. Its tooltip shows the total of each kind of coin.

### 🔒 Coins can't be counterfeited

Every coin says *Struck by* its bank. Survival players can't get that line: an anvil only renames items, in italics. Coins from different banks don't stack together.

### 🛠️ Menu for operators and bank owners

Everything is set up in **dialog screens**: banks, mints, exchange offices, shops and their owners, with text fields, sliders, checkboxes and a help screen.

Operators open the menu once with `/function minted_coins:mint/menu`, then use `/trigger minted_coins.mint.menu`. They can also name **bank owners**: players who place and remove the mints and exchange offices of their bank, without being operators.

<details>
<summary>Full details</summary>

**Rates.** At 8 coins per ingot, the mint keeps one ninth of the metal: 9 coins still melt back into 1 ingot with the vanilla recipe, so nobody gains anything by melting coins. Mints offering buyback take coins back without loss, at the bank's rate. Set a coin to 0 and the bank doesn't strike it at all.

**Diamond coins** are struck on prismarine crystals, because there is no diamond nugget. Instead of a recipe, mints offering buyback take them back for diamonds.

**Small coins** are struck on firework stars, tinted with the colour of their metal. One pattern names all four (`Half %s`, `%s Shard`…).

**Names.** The names of a bank and its coins are typed into the menu. An empty field takes the name of a renamed item: a gold nugget renamed *Aldorian Crown* in your inventory names the gold coins. When a coin is renamed, coins struck under the old name keep it, and mints offering conversion exchange them one for one.

**Exchange rate.** It follows the metal: if one bank strikes 8 gold coins per ingot and the other 9, 9 coins of the second are worth 8 of the first. The office's commission comes on top, rounded against the player, within 2 %.

**Shops.** The licence price is set for each bank. The merchant needs 3 free blocks above the container. An offer keeps the exact item, enchantments and name included. **Rename** gives the shop the name of a name tag, **Show the name** makes it float above the merchant (it is hidden by default), and **Close the shop…** unlocks the container and hands the licence back. Nothing in vanilla stops a player from breaking the container: protect shops with your server's usual means (claims, adventure mode, spawn protection).

**Bank owners.** Owners place mints with every trade except the coins of other banks, and exchange offices for every other bank at 10 coins for 9. They also remove the bank's shops. They don't change names or rates: in vanilla, a player who isn't an operator can only send numbers from a dialog. An operator can edit what they placed.

**Unloaded mints** follow every change the next time their chunk is loaded.

</details>

## 🎨 Resource pack

The data pack works on its own, with English text. The companion resource pack **Minted Coins Resources** is recommended. It adds:

- **3D coins** in hand, and piles that grow with the stack: one coin, a small pile, a large pile and a heap.
- Models for the **purse**, the **counter** and the **shop** items: a parchment licence with a wax seal, a golden key, and a hanging sign with a crowned coin.
- **Coin icons** in the menus.
- **English, French, German and Spanish** translations.

## 🔄 Updating from 1.0

Each mint of version 1.0 becomes a bank with the same name, coins and settings. Its coins and purses stay valid. Operators no longer need the `minted_coins.admin` tag: they open the menu with `/function minted_coins:mint/menu`.

After updating, **leave and rejoin the world**: dialogs only load with the world, so `/reload` is not enough for the menus.

## 📦 Compatibility

| | |
|---|---|
| **Pack version** | 2.0 |
| **Minecraft versions** | 26.3 |
| **Type** | Data Pack (no mods required) |
| **Recommended** | Minted Coins Resources (resource pack) |
| **License** | All Rights Reserved ([details](https://github.com/Azerxim/MC-Minted-Coins/blob/main/LICENSE)) |

## 📥 Installation

1. Drop the downloaded `Minted-Coins-2.0-MC-26.3.zip` into `.minecraft/saves/<your_world>/datapacks/`, then run `/reload` or restart the world.
2. Optionally, drop `Minted-Coins-Resources-2.0-MC-26.3.zip` into `.minecraft/resourcepacks/` and enable it in **Options → Resource Packs**.
3. As an operator, run `/function minted_coins:mint/menu`, then create a bank and place its first mint.

## 📄 License

Minted Coins © 2026 Azerxim. All rights reserved: you may play with it, use it on servers, add it to modpacks that download it from its official page and show it in videos, but not re-upload it or share a modified version. See [LICENSE](https://github.com/Azerxim/MC-Minted-Coins/blob/main/LICENSE) for the details.
