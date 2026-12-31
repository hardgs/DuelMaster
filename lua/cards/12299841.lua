-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12299841, "Wind-Up Soldier", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase: You can increase this card's Level by 1 and ATK by 400, until the End Phase.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
    end,
  }
end)
