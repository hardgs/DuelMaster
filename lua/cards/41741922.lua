-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41741922, "Lava Dragon", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "You can Tribute this face-up Defense Position card to Special Summon 2 Level 3 or lower Dragon-Type monsters: 1 from your hand, and 1 from your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "hand", filter = { race = "Dragon", kind = "monster", levelMax = 3, faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
