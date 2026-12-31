-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95789089, "Kangaroo Champ", function(c)
  c:continuous{
    range = { "monster" },
    description = "A monster that battles with this card is changed to Defense Position after damage calculation.",
  }
end)
