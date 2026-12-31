-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49808196, "Metabo Globster", function(c)
  c:ignition{
    range = { "monster" },
    description = "When you Tribute this card for the Tribute Summon of a DARK monster, Special Summon 3 \"Metabo Tokens\" (Fiend-Type/DARK/Level 1/ATK 0/DEF 0) in Defense Position.",
    operation = function(g)
      kit.op(g, { op = "token", count = 3, name = "Metabo Tokens", atk = 0, def = 0, level = 1, attribute = "DARK", pos = "defense" })
    end,
  }
end)
