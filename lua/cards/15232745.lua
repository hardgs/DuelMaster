-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15232745, "Number 1: Numeron Gate Ekam", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
end)
