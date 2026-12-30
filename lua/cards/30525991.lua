-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(30525991, "Witch Doctor of Sparta", function(c)
  c:ignition{ range = { "monster" }, description = "Inflict 500 damage to your opponent each time a monster(s) is Special Summoned from either player's Deck.", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
