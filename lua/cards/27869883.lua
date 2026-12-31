-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27869883, "Shadowpriestess of Ohm", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 1 face-up DARK monster you control to inflict 800 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "opponent", where = "monster", filter = { attribute = "DARK", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
