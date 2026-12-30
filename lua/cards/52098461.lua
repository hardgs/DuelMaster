-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52098461, "Wrath of Neos", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Return it to the Deck and destroy all cards on the field.", operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)
