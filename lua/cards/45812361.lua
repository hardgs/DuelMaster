-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45812361, "Cardcar D", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase 1, if this card was Normal Summoned this turn: You can Tribute this card; draw 2 cards, then it becomes the End Phase.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
