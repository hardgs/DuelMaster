-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54493213, "Helios - The Primordial Sun", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card's ATK and DEF are each equal to the number of removed from play monsters x 100.",
  }
end)
