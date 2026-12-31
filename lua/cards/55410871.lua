-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55410871, "Blue-Eyes Chaos MAX Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your opponent cannot target this card with card effects, also it cannot be destroyed by your opponent's card effects.",
    props = { "cannot_be_targeted" },
  }
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, inflict double piercing battle damage.",
    props = { "piercing" },
  }
end)
