-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43140791, "Worm Bait", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control an Insect monster: Special Summon 2 \"Worm Tokens\" (Insect/EARTH/Level 1/ATK 0/DEF 0). You cannot Normal or Special Summon any Level 3 or 4 monsters the turn you activate this card.",
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Worm Tokens", atk = 0, def = 0, level = 1, attribute = "EARTH" })
    end,
  }
end)
