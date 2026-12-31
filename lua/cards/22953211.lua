-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22953211, "Bellcat Fighter", function(c)
  c:ignition{
    range = { "monster" },
    description = "3 monsters, including a Token\nWhen this card destroys an opponent's monster by battle: You can Special Summon 1 \"Bellcat Token\" (Machine/WIND/Level 4/ATK 2000/DEF 2000) in Defense Position.",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Bellcat", atk = 0, def = 0, level = 4, attribute = "WIND", pos = "defense" })
    end,
  }
end)
