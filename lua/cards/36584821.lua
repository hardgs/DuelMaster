-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36584821, "Gren Maju Da Eiza", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card's ATK/DEF are each equal to the number of your banished cards x 400.",
  }
end)
