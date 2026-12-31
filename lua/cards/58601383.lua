-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58601383, "Gaia Drake, the Universal Force", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be targeted by, or destroyed by, the effects of Effect Monsters.",
    props = { "cannot_be_targeted" },
  }
end)
