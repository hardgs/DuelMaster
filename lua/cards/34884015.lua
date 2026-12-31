-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34884015, "Soul Pendulum", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 2 cards in your Pendulum Zones; change each target's Pendulum Scale by 1 (min. 1). Each time your Pendulum Monster(s) is Pendulum Summoned, place 1 counter on this card. Pendulum Monsters on the field gain 300 ATK for each counter on this card. You can remove 3 counters from this card",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "counter", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, atk = 300, dur = "end_turn" })
      kit.op(g, { op = "counter", mode = "remove", kind = "counter", n = 3, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "pendulumSummon" })
      kit.op(g, { op = "pendulumSummon" })
    end,
  }
end)
