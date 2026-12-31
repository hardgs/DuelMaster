-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54878498, "Kelbek", function(c)
  c:continuous{
    range = { "monster" },
    description = "A monster that attacks this card returns to the hand. Damage calculation is applied normally.",
  }
end)
