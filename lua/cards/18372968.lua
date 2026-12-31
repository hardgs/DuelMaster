-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18372968, "Razor Lizard", function(c)
  c:ignition{
    range = { "monster" },
    description = "While you control another Reptile-Type monster, if this card attacks a face-down Defense Position monster, destroy the monster immediately with this card's effect without flipping it face-up or applying damage calculation.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
