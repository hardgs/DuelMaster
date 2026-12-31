-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23303072, "Montage Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be Normal Summoned/Set. Must be Special Summoned (from your hand) by sending 3 other monsters from your hand to the Graveyard, and cannot be Special Summoned by other ways. This card's ATK becomes the combined original Levels of the sent monsters x 300.",
  }
end)
