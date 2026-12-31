-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81109178, "Fire Cracker", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard this card; inflict 1000 damage to your opponent, and if you do, skip your next Draw Phase.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the End Phase: Remove all counters from this card that were placed by its effect, and if you do, inflict 300 damage to your opponent for each.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "removeAll", kind = "all", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
