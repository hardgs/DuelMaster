-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62411042, "Ibicella Lutea", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle while you control another monster.",
    props = { "indestructible_battle" },
  }
end)
