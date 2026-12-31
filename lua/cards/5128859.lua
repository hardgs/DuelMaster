-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5128859, "Elemental HERO Marine Neos", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(You do not use \"Polymerization\".) Once per turn: You can destroy 1 random card in your opponent's hand.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
