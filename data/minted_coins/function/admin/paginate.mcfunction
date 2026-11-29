# keeps in minted_coins:tmp queue only the entries of page $page (from 0, 6 entries a page), after bringing $page within the pages;
# $pages = the number of pages (at least 1), $count = the number of entries before the cut
execute store result score $count minted_coins.data if data storage minted_coins:tmp queue[]
scoreboard players set $page_size minted_coins.data 6
scoreboard players operation $pages minted_coins.data = $count minted_coins.data
scoreboard players add $pages minted_coins.data 5
scoreboard players operation $pages minted_coins.data /= $page_size minted_coins.data
execute if score $pages minted_coins.data matches ..0 run scoreboard players set $pages minted_coins.data 1
scoreboard players operation $last minted_coins.data = $pages minted_coins.data
scoreboard players remove $last minted_coins.data 1
execute if score $page minted_coins.data > $last minted_coins.data run scoreboard players operation $page minted_coins.data = $last minted_coins.data
execute if score $page minted_coins.data matches ..-1 run scoreboard players set $page minted_coins.data 0
scoreboard players operation $skip minted_coins.data = $page minted_coins.data
scoreboard players operation $skip minted_coins.data *= $page_size minted_coins.data
function minted_coins:admin/paginate_skip
function minted_coins:admin/paginate_cut
