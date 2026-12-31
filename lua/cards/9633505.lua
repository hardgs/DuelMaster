-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9633505, "Guardian Kay'est", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card is unaffected by Spell effects and cannot be targeted for attacks, but does not prevent your opponent from attacking you directly.",
    props = { "indestructible_effect" },
  }
end)
