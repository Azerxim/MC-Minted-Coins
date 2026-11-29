# {id, uuid}: succeeds when this player owns bank id
$return run execute if data storage minted_coins:registry banks[{id:$(id),owners:[{uuid:$(uuid)}]}]
