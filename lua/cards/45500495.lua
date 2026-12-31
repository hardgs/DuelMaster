-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45500495, "Queen of Thorns", function(c)
  c:continuous{
    range = { "monster" },
    description = "Each player must pay 1000 LP for each monster Normal or Special Summoned from their hand, except for Plant-Type monsters.",
  }
end)
