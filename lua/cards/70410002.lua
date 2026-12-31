-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70410002, "The Accumulator", function(c)
  c:continuous{
    range = { "monster" },
    description = "Gains ATK equal to the combined Link Ratings of all Link Monsters on the field x 300.",
  }
end)
