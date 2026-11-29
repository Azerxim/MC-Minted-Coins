# as a shop villager, with its entry in minted_coins:tmp shop: its name shows above it unless the shop hides it
# (hidden, it still shows when a player looks straight at the merchant, and in the title of its trading screen)
execute if data storage minted_coins:tmp shop{hide_name:1b} run return run data modify entity @s CustomNameVisible set value 0b
data modify entity @s CustomNameVisible set value 1b
