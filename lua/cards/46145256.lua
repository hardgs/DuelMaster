-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46145256, "Barrier Statue of the Heavens", function(c)
  c:continuous{
    range = { "monster" },
    description = "No monsters can be Special Summoned, except for LIGHT monsters.",
  }
end)
