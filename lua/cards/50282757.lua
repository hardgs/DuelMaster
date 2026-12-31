-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50282757, "Evil HERO Infernal Sniper", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During each of your Standby Phases: Inflict 1000 damage to your opponent.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
