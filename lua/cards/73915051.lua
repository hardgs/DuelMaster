-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73915051, "Scapegoat", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Special Summon 4 \"Sheep Tokens\" (Beast/EARTH/Level 1/ATK 0/DEF 0) in Defense Position. They cannot be Tributed for a Tribute Summon. You cannot Summon other monsters the turn you activate this card (but you can Normal Set).",
    operation = function(g)
      kit.op(g, { op = "token", count = 4, name = "Sheep Tokens", atk = 0, def = 0, level = 1, attribute = "EARTH", pos = "defense" })
    end,
  }
end)
