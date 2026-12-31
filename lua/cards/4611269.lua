-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4611269, "Lion Alligator", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you control a Reptile-Type monster (other than this card), if a Reptile-Type monster you control attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    props = { "piercing" },
  }
end)
