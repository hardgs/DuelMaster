-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22493811, "Multiplication of Ants", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Tribute 1 Insect-Type Monster on your side of the field. Special Summon 2 \"Army Ant Tokens\" (Insect-Type/EARTH/Level 4/ATK 500/DEF 1200) on your side of the field. The tokens cannot be used as a Tribute for a Tribute Summon.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Insect", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "token", count = 2, name = "Army Ant Tokens", atk = 0, def = 0, level = 4, attribute = "EARTH" })
    end,
  }
end)
