-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41382147, "Rallis the Star Bird", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains ATK equal to the Level of the monster that it battles x 200 during the Damage Step only. If this card attacks, it is removed from play at the end of the Damage Step and returned to your side of the field in face-up Attack Position at the beginning of your next turn's Battle Phase.",
  }
end)
