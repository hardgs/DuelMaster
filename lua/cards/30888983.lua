-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30888983, "The Selection", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Pay 1000 Life Points. Negate the Summon of a monster that has the same Type as a monster on the field, and destroy it.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
