-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98049915, "Mystic Lamp", function(c)
  c:continuous{
    range = { "monster" },
    description = "This monster can attack your opponent's Life Points directly.",
  }
end)
