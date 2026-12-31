-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72443568, "Silent Magician LV8", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by your opponent's Spell effects.",
    props = { "indestructible_effect" },
  }
end)
