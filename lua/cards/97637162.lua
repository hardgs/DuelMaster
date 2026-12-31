-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97637162, "Handigallop", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot attack directly. Gains ATK equal to the difference between your LP and your opponent's. If your LP are higher than your opponent's, you take any battle damage your opponent would have taken from battles involving this attacking card, instead.",
  }
end)
