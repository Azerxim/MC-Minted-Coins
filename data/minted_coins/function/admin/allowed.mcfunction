# succeeds when the player may see bank $target: an operator, or one of its owners; sets $op (1 for an operator)
execute store result score $op minted_coins.data run scoreboard players get @s minted_coins.op
execute if score $op minted_coins.data matches 1 run return 1
return run function minted_coins:admin/owns_target
