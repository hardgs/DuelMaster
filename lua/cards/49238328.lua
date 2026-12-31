-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49238328, "Pot of Extravagance", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "At the start of your Main Phase 1: Banish 3 or 6 random face-down cards from your Extra Deck, face-down; draw 1 card for every 3 cards banished. For the rest of this turn after this card resolves, you cannot draw any cards by card effects.",
    condition = function(g) return (g.phase == "main1" or ("main1" == "main1" and g.phase == "main2")) and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
