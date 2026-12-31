-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12076263, "Wind-Up Dog", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase: You can increase this card's Level by 2 and ATK by 600, until the End Phase.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 2, dur = "end_turn" })
    end,
  }
end)
