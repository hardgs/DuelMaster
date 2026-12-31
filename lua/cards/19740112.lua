-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19740112, "Barrier Statue of the Drought", function(c)
  c:continuous{
    range = { "monster" },
    description = "No monsters can be Special Summoned, except for EARTH monsters.",
  }
end)
