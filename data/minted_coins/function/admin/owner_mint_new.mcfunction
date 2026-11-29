# $action = 900000 + id, from an owner: places a mint of their bank 2 blocks in front of them, named after the bank,
# with the default trades of the new mint dialog (everything but the coins of every bank)
scoreboard players operation $target minted_coins.data = $action minted_coins.data
scoreboard players remove $target minted_coins.data 900000
execute unless function minted_coins:admin/owns_target run return run tellraw @s {translate:"chat.minted_coins.operators_only",fallback:"Only operators can do this.",color:"red"}
execute store success score $ok minted_coins.data run function minted_coins:admin/select_bank
execute unless score $ok minted_coins.data matches 1 run return fail
function minted_coins:admin/defaults
data modify storage minted_coins:tmp bank set from storage minted_coins:tmp entry
data modify storage minted_coins:tmp mint set value {trades:{strike:1b,small:1b,convert:1b,buyback:1b,buyback_all:0b,purse:1b,licence:1b}}
data modify storage minted_coins:tmp mint.bank set from storage minted_coins:tmp bank.id
data modify storage minted_coins:tmp mint.name set from storage minted_coins:tmp bank.name
function minted_coins:mint/create
