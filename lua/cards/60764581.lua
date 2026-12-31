-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60764581, "Stray Lambs", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Special Summon 2 \"Lamb Tokens\" (Beast/EARTH/Level 1/ATK 0/DEF 0) in Defense Position. You cannot Summon other monsters the turn you activate this card (but you can Set).",
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Lamb Tokens", atk = 0, def = 0, level = 1, attribute = "EARTH", pos = "defense" })
    end,
  }
end)
