-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84636823, "Spell Canceller", function(c)
  c:continuous{
    range = { "monster" },
    description = "Spell Cards, and their effects on the field, cannot be activated. Negate all Spell effects on the field.",
  }
end)
