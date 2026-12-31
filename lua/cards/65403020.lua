-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65403020, "The End of Anubis", function(c)
  c:continuous{
    range = { "monster" },
    description = "While this card is face-up on the field, all effects of Spell, Trap, and Monster Cards that target a card(s) in the Graveyard or that activate in the Graveyard are negated.",
  }
end)
