-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65961683, "Jurrac Velphito", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card attacks a face-down Defense Position monster, you can destroy the monster immediately with this card's effect without flipping it face-up or applying damage calculation.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
