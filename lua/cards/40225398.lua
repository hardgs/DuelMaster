-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40225398, "Twin-Sword Marauder", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    props = { "piercing" },
  }
end)
