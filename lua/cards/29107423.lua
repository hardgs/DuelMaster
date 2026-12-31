-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29107423, "Ruddy Rose Witch", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute this card; add 1 \"Witch of the Black Rose\" from your Deck to your hand, and if you do, take 1 Level 3 or lower Plant monster from your Deck and place it on top of your Deck, then immediately after this effect resolves, you can Normal Summon 1 \"Witch of the Black Rose\" from your hand.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "witch of the black rose" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "top" })
    end,
  }
  c:ignition{
    range = { "grave", "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; return 1 of your \"Black Rose Dragon\" or \"Ruddy Rose Dragon\" that is banished or in your GY to the Extra Deck.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = { "grave", "banished" }, filter = { names = { "black rose dragon", "ruddy rose dragon" }, race = "Dragon" }, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
end)
