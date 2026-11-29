# minted_coins:admin/paginate: drops the $skip first entries of minted_coins:tmp queue
execute unless score $skip minted_coins.data matches 1.. run return 0
data remove storage minted_coins:tmp queue[0]
scoreboard players remove $skip minted_coins.data 1
function minted_coins:admin/paginate_skip
