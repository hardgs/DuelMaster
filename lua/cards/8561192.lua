-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8561192, "Leo, the Keeper of the Sacred Tree", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your opponent cannot target this card with card effects, except during your Main Phase 2.",
    props = { "cannot_be_targeted" },
  }
end)
