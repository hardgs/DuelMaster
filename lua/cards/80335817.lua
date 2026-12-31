-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80335817, "Timebreaker Magician", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "pendulum_summoned",
    description = "When this card is Pendulum Summoned from the hand (and no other cards are Pendulum Summoned at the same time): You can make this card's ATK become double its original ATK.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 2, dur = "permanent" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 monster on the field; banish both it and this card from the field until your next Standby Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
