-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1434352, "Chaos Necromancer", function(c)
  c:continuous{
    range = { "monster" },
    description = "The ATK of this card is the number of Monster Cards in your Graveyard x 300.",
  }
end)
