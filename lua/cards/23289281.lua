-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23289281, "Karate Man", function(c)
  c:ignition{
    range = { "monster" },
    description = "If you used this effect, destroy this card during the End Phase.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
