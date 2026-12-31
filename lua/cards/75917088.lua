-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75917088, "Princess Pikeru", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During your Standby Phase, gain 800 Life Points for each monster you control.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "heal", n = 800, who = "me" })
    end,
  }
end)
