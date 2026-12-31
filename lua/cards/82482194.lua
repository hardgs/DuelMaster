-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82482194, "Millennium Scorpion", function(c)
  c:continuous{
    range = { "monster" },
    description = "Each time this card destroys 1 monster on your opponent's side of the field by battle and sends it to the Graveyard, this card gains 500 ATK.",
    stat = { atk = 500 },
  }
end)
