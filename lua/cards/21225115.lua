-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21225115, "Fossil Dragon Skullgios", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, inflict piercing battle damage.",
    props = { "piercing" },
  }
end)
