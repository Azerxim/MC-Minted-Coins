# {id}: adds minted_coins:tmp new_owner {uuid, name} to the owners of bank id
$execute unless data storage minted_coins:registry banks[{id:$(id)}].owners run data modify storage minted_coins:registry banks[{id:$(id)}].owners set value []
$data modify storage minted_coins:registry banks[{id:$(id)}].owners append from storage minted_coins:tmp new_owner
