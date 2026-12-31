-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62966332, "Convulsion of Nature", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "As long as this card remains face-up on the field, both players must turn their respective Decks upside down and proceed with the current Duel.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
