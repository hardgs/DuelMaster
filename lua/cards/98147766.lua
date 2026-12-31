-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98147766, "Genetic Woman", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add it to your hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
