-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15845914, "Magicians of Bonds and Unity", function(c)
  c:continuous{
    range = { "monster" },
    description = "While your opponent has 25 or more cards in their GY, this card gains 2500 ATK/DEF.",
    stat = { atk = 2500, def = 2500 },
  }
end)
