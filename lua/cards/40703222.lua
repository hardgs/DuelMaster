-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40703222, "Multiply", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Tribute 1 face-up \"Kuriboh\"; Special Summon as many \"Kuriboh Tokens\" (Fiend/DARK/Level 1/ATK 300/DEF 200) as possible, in Defense Position. They cannot be Tributed for a Tribute Summon.",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "as many \"Kuriboh Tokens", atk = 0, def = 0, level = 1, attribute = "DARK", pos = "defense" })
    end,
  }
end)
