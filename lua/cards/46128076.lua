-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46128076, "Ebon Magician Curran", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During your Standby Phase, inflict 300 damage to your opponent for each monster they control.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
