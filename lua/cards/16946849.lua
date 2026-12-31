-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16946849, "Synthetic Seraphim", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each time a Counter Trap Card is activated, immediately after it resolves, Special Summon 1 \"Synthetic Seraphim Token\" (Fairy/LIGHT/Level 1/ATK 300/DEF 300).",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Synthetic Seraphim", atk = 0, def = 0, level = 1, attribute = "LIGHT" })
    end,
  }
end)
