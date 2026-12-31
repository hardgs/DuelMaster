-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6992184, "Pendulum Encore", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's Main Phase: You can discard 1 card; immediately after this effect resolves, Pendulum Summon a Pendulum Monster(s), also for the rest of this turn after this card resolves, cards in your Pendulum Zones cannot activate their effects and cannot be destroyed by your card effects, ",
    condition = function(g) return g.isMyTurn and g.isMainPhase and (not g.isMyTurn) end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "pendulumSummon" })
      kit.op(g, { op = "toDeck", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
