-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88369727, "Foolish Return", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Return it to the Deck.", operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)
