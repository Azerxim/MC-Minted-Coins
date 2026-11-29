# as a shop villager, with its entry in minted_coins:tmp shop: its name only shows above it when the shop shows it
# (hidden by default, it still shows when a player looks straight at the merchant, and in the title of its trading screen)
execute if data storage minted_coins:tmp shop{show_name:1b} run return run data modify entity @s CustomNameVisible set value 1b
data modify entity @s CustomNameVisible set value 0b
