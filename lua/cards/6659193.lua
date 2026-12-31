-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6659193, "Performage Trapeze High Magician", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle or card effects while it has material.",
    props = { "indestructible_battle" },
  }
end)
