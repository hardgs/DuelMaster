-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41482598, "Mirage of Nightmare", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your opponent's Standby Phase: Draw cards until you have 4 cards in your hand. If you do, during your next Standby Phase after that: Randomly discard the same number of cards you drew (or your entire hand, if you do not have enough cards).",
    condition = function(g) return g.phase == "standby" and (not g.isMyTurn) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
