-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35215622, "Blindly Loyal Goblin", function(c)
  c:continuous{
    range = { "monster" },
    description = "As long as this card remains face-up on the field, control of this card cannot switch.",
  }
end)
