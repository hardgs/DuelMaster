-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9817927, "Gyaku-Gire Panda", function(c)
  c:continuous{
    range = { "monster" },
    description = "Increase the ATK of this card by 500 points for each monster on your opponent's side of the field. When this card attacks with an ATK that is higher than the DEF of your opponent's Defense Position monster, inflict the difference as Battle Damage to your opponent's Life Points.",
  }
end)
