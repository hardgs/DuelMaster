-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84968490, "Needlebug Nest", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Send the top 5 cards of your Deck to the GY.", operation = function(g) kit.op(g, { op = "mill", n = 5, who = "me" }) end }
end)
