-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44800181, "Combo Master", function(c)
  c:continuous{
    range = { "monster" },
    description = "If a Chain (of 2 or more Links) occurred in your Main Phase 1, this card can attack twice during the Battle Phase this turn.",
    props = { "attack_twice" },
  }
end)
