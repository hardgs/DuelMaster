-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76895648, "Dangerous Machine Type-6", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During each of your Standby Phases: Roll a six-sided die and apply the result.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "1: Discard 1 card.", "2: Your opponent discards 1 card.", "3: Draw 1 card.", "4: Your opponent draws 1 card.", "5: Destroy 1 monster your opponent controls.", "6: Destroy this card." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "discard", n = 1, filter = {} })
      end
      if opt == 2 then
        kit.op(g, { op = "discardRandom", who = "opponent", n = 1 })
      end
      if opt == 3 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
      if opt == 4 then
        kit.op(g, { op = "draw", n = 1, who = "opponent" })
      end
      if opt == 5 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
      if opt == 6 then
        kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
