-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59604521, "Trickstar Rhodode", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 \"Trickstar\" card, then target 1 \"Trickstar\" Link Monster in your GY; Special Summon it.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "trickstar" } } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "trickstar" }, kind = "monster", isLink = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Each time a card(s) is banished from your opponent's GY, immediately inflict 200 damage to your opponent for each card banished.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 200, who = "opponent" })
    end,
  }
end)
