-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35268887, "Damage Translation", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During the End Phase this turn, Special Summon 1 \"Ghost Token\" (Fiend-Type/DARK/Level 1/ATK 0/DEF 0) in Defense Position for each time you took effect damage this turn.",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Ghost", atk = 0, def = 0, level = 1, attribute = "DARK", pos = "defense" })
    end,
  }
end)
