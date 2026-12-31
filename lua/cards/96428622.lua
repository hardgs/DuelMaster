-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96428622, "Cybernetic Cyclopean", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you have no cards in your hand, this card gains 1000 ATK.",
    stat = { atk = 1000 },
  }
end)
