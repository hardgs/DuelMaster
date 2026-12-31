-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6142213, "Turbo Rocket", function(c)
  c:continuous{
    range = { "monster" },
    description = "While attacking, this card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
end)
