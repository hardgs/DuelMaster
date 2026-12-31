-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91123920, "The Agent of Force - Mars", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card is unaffected by any Spell Cards.",
    props = { "indestructible_effect" },
  }
end)
