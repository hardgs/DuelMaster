-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28348537, "Blizzard Princess", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute Summon this card in face-up Attack Position by Tributing 1 Spellcaster-Type monster.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Spellcaster", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
