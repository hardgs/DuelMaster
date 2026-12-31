-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28053763, "Dragonoid Generator", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    description = "During your Main Phase: You can Special Summon 1 \"Dragonoid Token\" (Machine/EARTH/Level 1/ATK 300/DEF 300) in Attack Position, you cannot Special Summon monsters from the Extra Deck for the rest of this turn, also during the End Phase your opponent Special Summons 1 \"Dragonoid Token\" to their field ",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Dragonoid", atk = 0, def = 0, level = 1, attribute = "EARTH" })
    end,
  }
end)
