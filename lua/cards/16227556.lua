-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16227556, "Inspection", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    description = "During your opponent's Standby Phase, you can pay 500 Life Points to randomly select 1 card in your opponent's hand and look at it.",
    condition = function(g) return g.phase == "standby" and (not g.isMyTurn) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
