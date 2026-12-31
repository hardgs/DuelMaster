-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81791932, "Snake Whistle", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when a Reptile-Type monster you control is destroyed. Special Summon 1 Level 4 or lower Reptile-Type monster from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Reptile", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
