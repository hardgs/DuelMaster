-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54537489, "Mare Mare", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can reduce this card's Level by 1, and if you do, Special Summon 1 \"Mini Mare Mare Token\" (Wyrm-Type/WATER/Level 1/ATK 300/DEF 200).",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = -1, dur = "end_turn" })
      kit.op(g, { op = "token", count = 1, name = "Mini Mare Mare", atk = 0, def = 0, level = 1, attribute = "WATER" })
    end,
  }
end)
