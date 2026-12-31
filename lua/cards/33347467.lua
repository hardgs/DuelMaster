-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33347467, "Ghost Ship", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be Normal Summoned or Set. Must first be Special Summoned (from your hand) by banishing 1 LIGHT monster from your Graveyard.",
  }
end)
