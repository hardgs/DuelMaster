-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73206827, "Light Barrier", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During your Standby Phase, toss a coin. If the result is Tails, the following effects are negated until your next Standby Phase: \u{25cf} When you Summon an \"Arcana Force\" monster, choose which effect to apply without tossing a coin. If an \"Arcana Force\" monster destroys an opponent's monster by battle, yo",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
