-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37613663, "Millennium Ankh", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "shuffle this card into the Deck instead of sending it to the GY.", operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "self" }, pos = "shuffle" }) end }
end)
