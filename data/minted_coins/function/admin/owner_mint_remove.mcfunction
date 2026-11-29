# $action = 300000 + id, from an owner: removes the mint or exchange office if it belongs to one of their banks
scoreboard players operation $target minted_coins.data = $action minted_coins.data
scoreboard players remove $target minted_coins.data 300000
execute store success score $ok minted_coins.data run function minted_coins:admin/select_mint
execute unless score $ok minted_coins.data matches 1 run return fail
execute store result score $target minted_coins.data run data get storage minted_coins:tmp entry.bank
execute unless function minted_coins:admin/owns_target run return run tellraw @s {translate:"chat.minted_coins.operators_only",fallback:"Only operators can do this.",color:"red"}
function minted_coins:admin/mint_remove
