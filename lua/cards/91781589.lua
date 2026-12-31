-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91781589, "Thunder of Ruler", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    event = "phase_start",
    description = "During your opponent's Standby Phase: You can activate this card; there is no Battle Phase this turn.",
    condition = function(g) return g.phase == "standby" and (not g.isMyTurn) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
