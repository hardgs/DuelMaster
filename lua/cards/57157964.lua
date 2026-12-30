-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(57157964, "Fossil Machine Skull Convoy", function(c)
  c:ignition{ range = { "monster" }, description = "You can inflict 1000 damage to your opponent.", operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)
