-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8594079, "Jurrac Brachis", function(c)
  c:continuous{
    range = { "monster" },
    description = "While another face-up \"Jurrac\" monster is on the field, this card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
end)
