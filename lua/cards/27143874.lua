-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27143874, "Dino-Sewing", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
  c:continuous{
    range = { "monster" },
    description = "If this card is targeted for an attack: This card gains 1000 ATK and DEF.",
    stat = { atk = 1000, def = 1000 },
  }
end)
