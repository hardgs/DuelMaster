-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70797118, "Thunder Nyan Nyan", function(c)
  c:ignition{
    range = { "monster" },
    description = "If there is a non-LIGHT monster on your side of the field, destroy this face-up card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
