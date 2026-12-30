-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(87170768, "Contact \"C\"", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your hand to the opponent's field in Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
