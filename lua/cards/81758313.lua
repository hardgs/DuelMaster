-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81758313, "Myriaday Dragon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the End Phase: You can pay 100 LP; place 1 Myriaday Counter on this card.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Myriaday", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can place 1 Myriaday Counter on this card for every 1000 points difference between your LP and your opponent's.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Myriaday", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
