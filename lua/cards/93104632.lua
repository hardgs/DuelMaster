-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93104632, "One-Time Passcode", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 1 \"Security Token\" (Cyberse/LIGHT/Level 4/ATK 2000/DEF 2000) in Defense Position.",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Security", atk = 0, def = 0, level = 4, attribute = "LIGHT", pos = "defense" })
    end,
  }
end)
