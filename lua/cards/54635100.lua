-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54635100, "Linkerbell", function(c)
  c:continuous{
    range = { "monster" },
    description = "You cannot Link Summon this card unless you have at least 3 more cards in your Extra Deck than your opponent's.",
  }
end)
