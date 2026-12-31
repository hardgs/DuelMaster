-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65810489, "Statue of the Wicked", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When this face-down card is destroyed and sent to the Graveyard, Special Summon 1 \"Wicked Token\" (Fiend-Type/DARK/Level 4/ATK 1000/DEF 1000) on your side of the field.",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Wicked", atk = 0, def = 0, level = 4, attribute = "DARK" })
    end,
  }
end)
