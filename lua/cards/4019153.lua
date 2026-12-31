-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4019153, "Number 4: Numeron Gate Catvari", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
end)
