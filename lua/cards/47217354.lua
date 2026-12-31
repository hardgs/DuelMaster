-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47217354, "Fabled Raven", function(c)
  c:continuous{
    range = { "monster" },
    description = "Once per turn: You can discard any number of cards, and if you do, this card gains 1 Level and 400 ATK for each discarded card, until the end of this turn.",
  }
end)
