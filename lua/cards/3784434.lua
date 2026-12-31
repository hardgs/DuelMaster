-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3784434, "Rampaging Rhynos", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card attacks the monster in its same column, this card gains 500 ATK during the Damage Step.",
    stat = { atk = 500 },
  }
end)
