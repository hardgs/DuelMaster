-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17197110, "Winds Over the Ice Barrier", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute any number of \"Ice Barrier\" monsters; Special Summon from your Deck that many Level 4 or lower \"Ice Barrier\" monsters with different names from each other.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "ice barrier" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ice barrier" }, kind = "monster", levelMax = 4, excludeSelf = true }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, except the turn this card was sent to the GY: You can banish this card from your GY, then target 1 of your \"Ice Barrier\" monsters that is banished or in your GY; add it to your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "me", filter = { names = { "ice barrier" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
