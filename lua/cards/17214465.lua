-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17214465, "Maiden of the Aqua", function(c)
  c:continuous{
    range = { "monster" },
    description = "As long as this card remains face-up on the field, the field is treated as \"Umi\" (however there is no increasing or decreasing of ATK/DEF due to \"Umi\"'s effect). If there is an active Field Spell Card on the field, this effect is not applied.",
  }
end)
