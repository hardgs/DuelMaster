-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58859575, "VW-Tiger Catapult", function(c)
  c:ignition{
    range = { "monster" },
    description = "(You do not use \"Polymerization\".) You can discard 1 card, then target 1 monster your opponent controls; change that target's battle position.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
