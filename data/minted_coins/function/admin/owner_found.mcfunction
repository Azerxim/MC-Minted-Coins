# as the player found by minted_coins:admin/owner_add: minted_coins:tmp new_owner = {uuid}
data modify storage minted_coins:tmp new_owner set value {}
data modify storage minted_coins:tmp new_owner.uuid set from entity @s UUID
