-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17484499, "Exchange of the Spirit", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "activated",
    description = "If both players have 15 or more cards in their Graveyards: Pay 1000 LP; each player swaps the cards in their Graveyard with the cards in their Deck, then shuffles their Deck. You can only activate 1 \"Exchange of the Spirit\" per Duel.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
