# shows the shops list of bank $target again, at the page the player was on
scoreboard players set @s minted_coins.view 3
scoreboard players operation @s minted_coins.view_id = $target minted_coins.data
function minted_coins:admin/shops_page
