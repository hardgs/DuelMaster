-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7102732, "Clear Rage Golem", function(c)
  c:ignition{ range = { "monster" }, description = "You can inflict 300 damage to your opponent for each card in their hand.", operation = function(g) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
end)
