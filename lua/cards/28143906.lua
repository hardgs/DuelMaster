-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28143906, "Roc from the Valley of Haze", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card is sent directly from your hand to the Graveyard, add this card to the Deck and shuffle it.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
