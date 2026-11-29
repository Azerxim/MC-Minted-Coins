# minted_coins:admin/paginate: keeps the 6 first entries of minted_coins:tmp queue
execute unless data storage minted_coins:tmp queue[6] run return 0
data remove storage minted_coins:tmp queue[6]
function minted_coins:admin/paginate_cut
