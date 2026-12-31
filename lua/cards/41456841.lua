-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41456841, "Metamorphosed Insect Queen", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the End Phase: You can Special Summon 1 \"Insect Monster Token\" (Insect/EARTH/Level 1/ATK 100/DEF 100).",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Insect Monster", atk = 0, def = 0, level = 1, attribute = "EARTH" })
    end,
  }
end)
