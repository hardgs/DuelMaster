-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1546123, "Cyber End Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, inflict piercing battle damage.",
    props = { "piercing" },
  }
end)
