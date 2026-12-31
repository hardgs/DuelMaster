-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91583378, "Exodia the Obliterator", function(c)
  c:ignition{
    range = { "monster" },
    description = "When you draw this card during your turn: You can reveal it; Special Summon it.",
    condition = function(g) return g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned during your turn: You can activate this effect; for the rest of this turn, neither player can activate cards or effects, except \"Exodia the Obliterator\", also you cannot Normal or Special Summon monsters.",
    condition = function(g) return kit.self_ok(g, "card") and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "At the start of the Damage Step, if this card battles: You can destroy as many monsters your opponent controls as possible, and if you do, inflict damage to your opponent equal to the total original ATK of those destroyed monsters.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
