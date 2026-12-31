-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90640901, "Reverse Buster", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card attacked a face-down Defense Position monster, at the start of the Damage Step: You can destroy that face-down monster.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = false }, n = { min = 1, max = 1 } } })
    end,
  }
end)
