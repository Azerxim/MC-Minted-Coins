# succeeds when the player owns bank $target
data modify storage minted_coins:tmp me set value {}
data modify storage minted_coins:tmp me.uuid set from entity @s UUID
execute store result storage minted_coins:tmp me.id int 1 run scoreboard players get $target minted_coins.data
return run function minted_coins:admin/owner_of with storage minted_coins:tmp me
