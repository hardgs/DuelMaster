-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11448373, "Grave Protector", function(c)
  c:continuous{
    range = { "monster" },
    description = "Any monster destroyed by battle is shuffled into the Deck instead of going to the Graveyard.",
  }
end)
