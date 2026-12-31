-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94997874, "Prediction Princess Tarotrei", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your End Phase: You can Special Summon 1 Flip monster from your hand or Graveyard in face-down Defense Position.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "During either player's turn: You can target 1 face-down monster on the field; ch", "During either player's turn: You can target 1 face-up monster on the field; chan" }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "changePos", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "facedown" })
      end
    end,
  }
end)
