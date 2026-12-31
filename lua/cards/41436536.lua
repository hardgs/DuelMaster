-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41436536, "Elemental HERO Phoenix Enforcer", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
end)
