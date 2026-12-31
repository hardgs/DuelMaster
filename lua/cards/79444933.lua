-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79444933, "Flame Spirit Ignis", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can Tribute 1 face-up FIRE monster to inflict 100 damage to your opponent for each FIRE monsters in your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "opponent", where = "grave", filter = { attribute = "FIRE", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
