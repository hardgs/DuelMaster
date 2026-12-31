-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71438011, "Ally of Justice Thunder Armor", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be Special Summoned. During the battle between an attacking \"Ally of Justice\" monster you control and a Defense Position monster whose DEF is lower than the ATK of the attacking monster, inflict the difference as Battle Damage to your opponent.",
  }
end)
