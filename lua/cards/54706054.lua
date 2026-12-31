-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54706054, "The Calibrator", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains ATK equal to the combined Ranks of all face-up Xyz Monsters your opponent controls x 300.",
  }
end)
