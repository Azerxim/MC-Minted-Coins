# Changelog

## 2.0

For Minecraft 26.3. Mints of version 1.0 are converted automatically: their coins stay valid (see *Updating from 1.0* below).

### Added

- **Banks**: a bank is a currency. It sets the names, rates, small change and conversion order of its coins, and can have any number of mints anywhere in the world. They all strike the same coins and take back each other's. Editing a bank updates all its mints at once, even unloaded ones (when their chunk loads).
- **Families of trades**: each mint chooses what it offers: strike, small change, conversion, buyback, purse and shop licence. One mint can strike coins while another only gives change.
- **Exchange offices**: merchants that change the coins of other banks for coins of their own bank, and back, metal by metal and at equal metal value. Their rate is set by two numbers, coins given and coins given back (10 → 9 by default).
- **Shops**: players buy a licence from a mint and use it while looking at a chest or barrel. A merchant appears on the container, a sign floats above it, and the player gets a key. The container becomes the stock, and only opens for whoever holds the key. The owner sets up to 12 offers from the sign: the goods go in the main hand, the price in coins in the off hand. Trades run out with the stock and follow it within a second. The name of the shop shows when looking at the merchant; the owner can make it float above it.
- **Bank owners**: operators can let players run a bank without being operators. Owners open the menu with `/trigger minted_coins.mint.menu`, place and remove the bank's mints and exchange offices (with default settings), and remove its shops.
- **Conversion**: 64 coins ↔ 1 coin of the next rank (by default 64 copper = 1 iron, 64 iron = 1 gold, 64 gold = 1 diamond). The order can be set coin by coin, or turned off.
- **Purse**: sold by mints for 1 leather and 1 string. It works like a bundle without any limit, holds the coins of its bank, and shows the total of each kind of coin in its tooltip.
- **Counter**: each mint stands behind a counter with a coin press, scales and stacks of coins. It has no hitbox, so clicks go through to the merchant.
- **Names typed in the menu**: the names of the bank and of its coins are typed straight into the creation menu. An empty field still takes the name of a renamed item.
- **Pages**: each mint, exchange office and shop has its own page in the menu, with Teleport and Remove… buttons, and Edit… for mints and exchange offices.
- **Editing**: banks, mints and exchange offices can be edited after creation. Renamed coins keep a recoinage trade, so coins struck under a former name can be exchanged one for one for coins under the new name.
- **Small coin name**: one pattern names the small coins of all four metals (`Half %s`, `%s Shard`…).
- **Buyback option**, off by default: a mint can also take back the coins of every other bank, at that bank's rates.
- **Help screen** in the menu, and lists of 6 per page with previous and next buttons.

### Changed

- **Operator access**: the `minted_coins.admin` tag is gone. Operators open the menu once with `/function minted_coins:mint/menu`, then use `/trigger minted_coins.mint.menu`. `/execute as <player> run function minted_coins:revoke` removes the access.
- **Buyback without loss**: mints buy coins back for ingots or diamonds at the bank's rate (at 8 coins per ingot, 8 coins give back 1 ingot). This replaces the fixed rate of 9 diamond coins for 1 diamond.
- **Small change follows the bank's rate**: 1 coin gives as many small coins as the bank strikes coins per ingot (8 by default), instead of always 9.
- The page of a bank now shows only its rates and buttons: *Mints and exchange offices*, *Shops*, *Owners*, *Edit bank* and *Remove bank*.

### Updating from 1.0

Each mint of version 1.0 becomes a bank with the same name, coins and settings, and the mint joins it with every family of trades. Coins and purses already carry the id of that bank, so they stay valid. After updating, leave and rejoin the world: dialogs only load with the world, so `/reload` is not enough for the menus.

### Resource pack (Minted Coins Resources 2.0)

- **Coin piles**: the model grows with the stack, in 3D and in the inventory: one coin up to 8, a small pile from 9, a large pile from 32 and a heap from 60.
- **32×32 textures** for coins, small coins and piles.
- New models for the **purse** (empty or full), the **counter** and the **shop** items (a parchment licence with a wax seal, a golden key, and a hanging sign with a crowned coin).
- **German and Spanish** translations, along with English and French.
