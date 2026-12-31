-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90075978, "W Nebula Meteorite", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During the End Phase this turn, change all face-up LIGHT Reptile-Type monsters you control to face-down Defense Position, then draw 1 card for each. After that, you can Special Summon 1 Level 7 or higher LIGHT Reptile-Type monster from your Deck.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Reptile", attribute = "LIGHT", kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, pos = "facedown" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Reptile", attribute = "LIGHT", kind = "monster", levelMin = 7 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
