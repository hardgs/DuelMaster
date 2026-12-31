-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84478195, "Barrier Statue of the Abyss", function(c)
  c:continuous{
    range = { "monster" },
    description = "No monsters can be Special Summoned, except for DARK monsters.",
  }
end)
