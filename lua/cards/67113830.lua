-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67113830, "Ghost of a Grudge", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "activated",
    description = "If your opponent has 8 or more cards in their Graveyard: The ATK of all monsters your opponent currently controls become 0.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
