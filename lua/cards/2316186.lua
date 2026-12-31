-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2316186, "Princess Curran", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During your Standby Phase, inflict 600 damage to your opponent for each monster they control.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 600, who = "opponent" })
    end,
  }
end)
