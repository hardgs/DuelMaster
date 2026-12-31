-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47247413, "Return", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "activated",
    description = "When your opponent adds a card(s) from the Graveyard to their hand: They must shuffle 1 of those cards into their Deck.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
