-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9433350, "Malefic Blue-Eyes White Dragon", function(c)
  c:ignition{
    range = { "monster" },
    description = "If there is no face-up Field Spell Card on the field, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
