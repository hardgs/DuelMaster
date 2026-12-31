-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82971335, "Fortune Lady Earth", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During each of your Standby Phases, increase the Level of this card by 1 (max 12).",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When the Level of this card increases, inflict 400 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 400, who = "opponent" })
    end,
  }
end)
