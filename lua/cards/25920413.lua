-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25920413, "Alien Skull", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 1 face-up Level 3 or lower monster on your opponent's side of the field to Special Summon this card to your opponent's side of the field.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", levelMax = 3, faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
