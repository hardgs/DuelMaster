-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36776089, "Sky Cavalry Centaurea", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by battle while it has Xyz Material.",
    props = { "indestructible_battle" },
  }
end)
