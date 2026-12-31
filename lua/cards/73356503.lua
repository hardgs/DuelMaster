-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73356503, "Barrier Statue of the Stormwinds", function(c)
  c:continuous{
    range = { "monster" },
    description = "No monsters can be Special Summoned, except for WIND monsters.",
  }
end)
