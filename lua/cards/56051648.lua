-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56051648, "Spider Egg", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When your opponent declares a direct attack, while you have 3 or more Insect monsters in your GY: Negate the attack, and if you do, Special Summon 3 \"Spider Tokens\" (Insect/EARTH/Level 1/ATK 100/DEF 100) in Attack Position.",
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
      kit.op(g, { op = "token", count = 3, name = "Spider Tokens", atk = 0, def = 0, level = 1, attribute = "EARTH" })
    end,
  }
end)
