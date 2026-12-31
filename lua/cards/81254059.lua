-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81254059, "Worm Queen", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute Summon this card in face-up Attack Position by Tributing 1 Reptile-Type \"Worm\" monster.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "worm" }, race = "Reptile", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
