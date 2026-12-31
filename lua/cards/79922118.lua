-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79922118, "Gingerbread House", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's Standby Phase: You can have as many monsters they control as possible gain 600 ATK, then destroy as many monsters they control as possible with 2500 or more ATK, and if you do, gain LP equal to the number of monsters destroyed x 500. (The ATK gain remains even if this card lea",
    condition = function(g) return g.phase == "standby" and (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 600, dur = "end_turn" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", atkMin = 2500 }, n = { min = 1, max = 1 } } })
    end,
  }
end)
