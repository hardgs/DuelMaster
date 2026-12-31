-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28201945, "Traptrix Nepenthes", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card is unaffected by the effects of \"Hole\" Normal Trap Cards.",
    props = { "indestructible_effect" },
  }
end)
