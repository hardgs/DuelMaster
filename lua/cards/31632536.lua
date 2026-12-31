-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31632536, "Laval Dual Slasher", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains effects based on the number of \"Laval\" monsters in your Graveyard:\n\u{25cf} 2+: Once per turn, if this card attacks a Defense Position monster, it can attack once again in a row.\n\u{25cf} 3+: If this card attacks a Defense Position monster, inflict piercing Battle Damage to your opponent.",
  }
end)
