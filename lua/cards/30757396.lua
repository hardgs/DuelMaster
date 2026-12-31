-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30757396, "Blood Mefist", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your opponent's Standby Phase: You can inflict 300 damage to your opponent for each card your opponent controls.",
    condition = function(g) return g.phase == "standby" and (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "Each time your opponent Sets a Spell or Trap Card(s): Inflict 300 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
