-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7183277, "Aurkus, Lightsworn Druid", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During each of your End Phases: Send the top 2 cards of your Deck to the Graveyard.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "mill", who = "me", n = 2 })
    end,
  }
end)
