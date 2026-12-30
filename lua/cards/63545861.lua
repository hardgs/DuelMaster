-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63545861, "Constellar Meteor", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "shuffle it into the Deck at the end of the Damage Step.", operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)
