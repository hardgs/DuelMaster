-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20436034, "Ring of Magnetism", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can only equip this card to a monster on your side of the field. Decrease the ATK and DEF of a monster equipped with this card by 500 points. In addition, all the monsters on your opponent's side of the field can only attack the monster equipped with this card, if they attack.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
