-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11548522, "Outstanding Dog Marron", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card is sent to your Graveyard, add it to your Deck and shuffle it.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
