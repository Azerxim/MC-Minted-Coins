# shows the list the player is on (minted_coins.view: 2 the mints of a bank, 3 its shops, otherwise the banks), at its page
execute if score @s minted_coins.view matches 2 run return run function minted_coins:admin/mints_page
execute if score @s minted_coins.view matches 3 run return run function minted_coins:admin/shops_page
function minted_coins:admin/list
