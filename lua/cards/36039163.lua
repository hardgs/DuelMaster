-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36039163, "Penguin Knight", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card is sent directly from your Deck to the Graveyard by an effect of a card controlled by your opponent, unite your Graveyard cards and your own Deck, shuffle them and form a new Deck.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
