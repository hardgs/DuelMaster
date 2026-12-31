-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46772449, "Evilswarm Exciton Knight", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "Once per chain, during your Main Phase or your opponent's Battle Phase, if your opponent has more total cards in their hand and field than you do (Quick Effect): You can detach 1 material from this card; destroy all other cards on the field, also your opponent takes no further damage this turn.",
    condition = function(g) return (g.isMyTurn and g.isMainPhase) end,
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
