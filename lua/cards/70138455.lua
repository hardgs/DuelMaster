-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70138455, "Blast Juggler", function(c)
  c:ignition{
    range = { "monster" },
    description = "Tribute this face-up card to select and destroy 2 face-up monsters with an ATK 1000 or less.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
