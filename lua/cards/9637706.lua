-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9637706, "Des Wombat", function(c)
  c:continuous{
    range = { "monster" },
    description = "Any damage to you from a card effect becomes 0.",
  }
end)
