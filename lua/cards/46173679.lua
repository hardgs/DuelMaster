-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46173679, "Fires of Doomsday", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Special Summon 2 \"Doomsday Tokens\" (Fiend/DARK/Level 1/ATK 0/DEF 0) in Defense Position. They cannot be Tributed for a Tribute Summon, unless it is for a DARK monster. You cannot Summon other monsters the turn you activate this card (but you can Normal Set).",
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Doomsday Tokens", atk = 0, def = 0, level = 1, attribute = "DARK", pos = "defense" })
    end,
  }
end)
