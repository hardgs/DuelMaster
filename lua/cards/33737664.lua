-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33737664, "Graverobber's Retribution", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    event = "phase_start",
    mandatory = true,
    description = "During each of your Standby Phases, inflict 100 points of damage to your opponent's Life Points for each of your opponent's monsters that have been removed from play.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 100, who = "opponent" })
    end,
  }
end)
