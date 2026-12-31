-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99267150, "Five-Headed Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle with a DARK, EARTH, WATER, FIRE, or WIND monster.",
    props = { "indestructible_battle" },
  }
end)
