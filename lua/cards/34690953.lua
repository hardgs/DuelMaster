-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34690953, "Curse of Aramatir", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can Special Summon 1 \"Adventurer Token\" (Fairy/EARTH/Level 4/ATK 2000/DEF 2000) to either field, then send 1 card from your hand to the GY. You cannot Special Summon monsters the turn you activate this effect, except \"Adventurer Tokens\" and monsters that mention it. If a ",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Adventurer", atk = 0, def = 0, level = 4, attribute = "EARTH" })
      kit.op(g, { op = "token", count = 1, name = "monsters the turn you activate this effect, except \"Adventurer Tokens", atk = 0, def = 0, level = 1 })
      kit.op(g, { op = "token", count = 1, name = "Adventurer", atk = 0, def = 0, level = 1 })
    end,
  }
end)
