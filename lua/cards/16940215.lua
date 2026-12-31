-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16940215, "Naturia Vein", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card and 1 \"Naturia\" monster to negate the activation of your opponent's Spell or Trap Card, and destroy it.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
