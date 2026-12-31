-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45985838, "Solar Flare Dragon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During each of your End Phases: Inflict 500 damage to your opponent.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
