-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51788412, "Chaos Ancient Gear Giant", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by Spell/Trap effects.",
    props = { "indestructible_effect" },
  }
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    props = { "piercing" },
  }
end)
