-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14318794, "Life Absorbing Machine", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    event = "phase_start",
    mandatory = true,
    description = "During your Standby Phase, gain Life Points equal to half of the total Life Points you paid during your last turn.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
