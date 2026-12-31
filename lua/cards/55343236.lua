-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55343236, "Malefic Red-Eyes Black Dragon", function(c)
  c:ignition{
    range = { "monster" },
    description = "If there is no face-up Field Spell on the field, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
