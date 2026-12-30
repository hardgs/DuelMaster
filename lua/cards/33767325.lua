-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33767325, "Meteor of Destruction", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Inflict 1000 damage to your opponent.", operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)
