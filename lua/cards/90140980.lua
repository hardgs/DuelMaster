-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90140980, "Ojama King", function(c)
  c:continuous{
    range = { "monster" },
    description = "Select up to 3 of your opponent's Monster Card Zones. The selected zones cannot be used.",
  }
end)
