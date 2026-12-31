-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54749427, "Destiny HERO - Defender", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During each of your opponent's Standby Phases: Your opponent draws 1 card.",
    condition = function(g) return g.phase == "standby" and (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "opponent" })
    end,
  }
end)
