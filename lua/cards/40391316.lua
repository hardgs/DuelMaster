-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40391316, "Ojama Knight", function(c)
  c:continuous{
    range = { "monster" },
    description = "Select up to 2 of your opponent's Monster Card Zones. The selected zones cannot be used.",
  }
end)
