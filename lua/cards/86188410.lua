-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86188410, "Elemental HERO Wildheart", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card is unaffected by Trap effects.",
    props = { "indestructible_effect" },
  }
end)
