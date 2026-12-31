-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81782101, "Reptia Egg", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Standby Phase of your next turn after this card was Normal Summoned: You can Tribute this card; Special Summon up to 3 Level 4 or lower Reptile and/or Rock monsters from your hand and/or Deck (if you Special Summon 2 or more monsters, they must have the same name), but banish them during ",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "banished", "hand" }, filter = { race = "Reptile", kind = "monster", levelMax = 4 }, n = { min = 3, max = 3 } }, pos = "attack" })
    end,
  }
end)
