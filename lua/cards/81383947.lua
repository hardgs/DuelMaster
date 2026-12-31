-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81383947, "White Magician Pikeru", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During your Standby Phase, increase your Life Points by 400 points for each monster on your side of the field.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
