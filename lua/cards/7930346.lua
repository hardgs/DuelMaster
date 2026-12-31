-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7930346, "Origami Goddess", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can toss a coin until the result is tails, and if you do, draw 1 card for every 2 heads.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
