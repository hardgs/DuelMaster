-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96823189, "Dragon of Pride and Soul", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you have 25 or more cards in your GY, this card gains 2500 ATK/DEF.",
    stat = { atk = 2500, def = 2500 },
  }
end)
