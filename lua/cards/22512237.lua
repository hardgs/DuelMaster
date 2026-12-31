-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22512237, "Mechanical Hound", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you have no cards in your hand, your opponent cannot activate Spell Cards.",
    props = { "lock_spell" },
  }
end)
