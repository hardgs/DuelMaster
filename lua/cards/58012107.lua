-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58012107, "Alien Psychic", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card is changed to Defense Position when it is Normal Summoned or Flip Summoned. Monsters with A-Counters cannot declare an attack.",
  }
end)
