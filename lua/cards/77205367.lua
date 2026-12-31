-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77205367, "Number C96: Dark Storm", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by battle, also all battle damage you take from battles involving this card is also inflicted to your opponent.",
    props = { "indestructible_battle" },
  }
end)
