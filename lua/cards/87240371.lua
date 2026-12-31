-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87240371, "Beetrooper Descent", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 1 \"Beetrooper Token\" (Insect/EARTH/Level 3/ATK 1000/DEF 1000), then if you control an Insect monster with 3000 or more ATK, you can destroy 1 other Spell/Trap on the field.",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Beetrooper", atk = 0, def = 0, level = 3, attribute = "EARTH" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spelltrap", excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
