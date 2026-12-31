-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67211766, "Majioshaleon", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your opponent cannot select this card as an attack target while they control any Spell/Trap Cards. During battle between this attacking card and a Defense Position monster whose DEF is lower than the ATK of this card, inflict the difference as Battle Damage to your opponent.",
  }
end)
