-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78266168, "Giant Axe Mummy", function(c)
  c:continuous{
    range = { "monster" },
    description = "You can flip this card into face-down Defense Position once per turn during your Main Phase. If the ATK of a monster on your opponent's side of the field that attacks this card in face-down Defense Position is lower than the DEF of this monster, the attacking monster is destroyed.",
  }
end)
