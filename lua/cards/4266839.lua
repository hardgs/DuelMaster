-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4266839, "Kiseitai", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During each of your opponent's Standby Phases, increase your Life Points by half of the ATK of the monster equipped with this card.",
    condition = function(g) return g.phase == "standby" and (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
