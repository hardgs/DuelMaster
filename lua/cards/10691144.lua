-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10691144, "Mirror of the Ice Barrier", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "During this turn, each time a card(s) is removed from play from your hand, your side of the field, and/or your Graveyard by the effect of an opponent's Effect Monster: \u{25cf} If a card in your hand is removed from play, remove from play up to 2 random cards in your opponent's hand. \u{25cf} If a card you contro",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
