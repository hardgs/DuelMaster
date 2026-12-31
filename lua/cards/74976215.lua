-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74976215, "Cross-Sword Beetle", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you control an Insect-Type monster (other than this card), if an Insect-Type monster you control attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    props = { "piercing" },
  }
end)
