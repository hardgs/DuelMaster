-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85908279, "Invoked Cocytus", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your opponent cannot target this card with card effects.",
    props = { "cannot_be_targeted" },
  }
end)
