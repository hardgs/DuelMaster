-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42230449, "Number 2: Numeron Gate Dve", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
end)
