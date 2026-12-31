-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44792253, "D.D. Destroyer", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card on the field is removed from play, you can select 1 face-up card your opponent controls and destroy it.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
