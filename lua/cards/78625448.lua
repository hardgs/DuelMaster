-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78625448, "Number 3: Numeron Gate Trini", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
end)
