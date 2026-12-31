-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30276969, "Reese the Ice Mistress", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by battle with a Level 4 or higher monster.",
    props = { "indestructible_battle" },
  }
end)
