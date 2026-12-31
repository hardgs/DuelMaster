-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42166000, "Egyptian God Slime", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
end)
