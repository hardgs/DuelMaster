-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19505896, "Nettles", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this face-up card would be destroyed, you can destroy 1 face-up Plant-Type monster you control instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Plant", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
