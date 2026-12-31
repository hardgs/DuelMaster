-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37957847, "Insect Princess", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card destroys an Insect monster by battle: This card gains 500 ATK.",
    stat = { atk = 500 },
  }
end)
