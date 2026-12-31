-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60417395, "Darkness Neosphere", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
end)
