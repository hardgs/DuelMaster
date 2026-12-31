-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34848821, "Brigrand the Glory Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
end)
