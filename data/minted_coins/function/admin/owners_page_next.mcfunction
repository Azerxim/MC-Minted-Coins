# minted_coins:admin/owners_page: appends the button of the first owner of minted_coins:tmp oqueue, then the next ones
execute unless data storage minted_coins:tmp oqueue[0] run return 0
data modify storage minted_coins:tmp o set from storage minted_coins:tmp oqueue[0]
data modify storage minted_coins:tmp o.bank set from storage minted_coins:tmp page.id
data modify storage minted_coins:tmp o.self set from storage minted_coins:tmp page.self
function minted_coins:admin/owners_page_owner with storage minted_coins:tmp o
data remove storage minted_coins:tmp oqueue[0]
function minted_coins:admin/owners_page_next
