-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70391588, "Star Siphon", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When a Synchro Monster(s) is Special Summoned: Target 1 of them; Special Summon 1 \"Siphon Token\" (Spellcaster-Type/DARK/Level 1/ATK 0/DEF 0). Its Level becomes that monster's current Level and that monster's Level becomes 1.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Siphon", atk = 0, def = 0, level = 1, attribute = "DARK" })
      kit.op(g, { op = "level", sel = { t = "target", n = { min = 1, max = 99, all = true } }, value = 1, dur = "permanent" })
    end,
  }
end)
