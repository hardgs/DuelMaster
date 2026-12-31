-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53413628, "Code Talker", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle or your opponent's card effects, while this card points to a monster.",
    props = { "indestructible_battle" },
  }
end)
