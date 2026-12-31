-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73776643, "Papa-Corn", function(c)
  c:continuous{
    range = { "monster" },
    description = "While a Field Spell Card is face-up on the field, this card gains 1000 ATK.",
    stat = { atk = 1000 },
  }
end)
