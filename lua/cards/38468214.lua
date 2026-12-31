-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38468214, "Alien Hypno", function(c)
  c:ignition{
    range = { "monster" },
    description = "While this card is face-up on the field, you can Normal Summon it to have it be treated as an Effect Monster with this effect: \u{25cf} During your Main Phase, you can select 1 monster your opponent controls with an A-Counter(s), and take control of it while this card is on the field.",
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "target", n = { min = 1, max = 99, all = true } }, who = "me" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During each of your End Phases, remove 1 A-Counter from each controlled monster.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "remove", kind = "A", n = 1, sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If all A-Counters are removed from one of these monsters, destroy it.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
