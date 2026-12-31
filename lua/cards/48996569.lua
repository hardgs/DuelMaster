-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48996569, "Elemental HERO Grand Neos", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(You do not use \"Polymerization\".) Once per turn: You can target 1 monster your opponent controls; return that target to the hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
