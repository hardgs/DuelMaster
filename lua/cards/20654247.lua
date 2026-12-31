-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20654247, "Blue-Eyes Chaos Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your opponent cannot target this card with card effects, also it cannot be destroyed by your opponent's card effects.",
    props = { "cannot_be_targeted" },
  }
end)
