-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91554542, "Neo Flamvell Sabre", function(c)
  c:continuous{
    range = { "monster" },
    description = "While your opponent has 4 or less cards in their Graveyard, this card gains 600 ATK.",
    stat = { atk = 600 },
  }
  c:continuous{
    range = { "monster" },
    description = "While your opponent has 8 or more cards in their Graveyard, this card loses 300 ATK.",
    stat = { atk = -300 },
  }
end)
