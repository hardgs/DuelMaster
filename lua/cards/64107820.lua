-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64107820, "Future Glow", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate this card by banishing 1 Psychic-Type monster from your Graveyard, and note its Level; all Psychic-Type monsters you control gain ATK equal to that Level x 200.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
