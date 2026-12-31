-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80402389, "Verdant Sanctuary", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "destroyed",
    description = "When a face-up Insect monster is destroyed by battle or card effect and sent to the GY: Its controller can add 1 Insect monster with the same Level as the destroyed monster from their Deck to their hand.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
