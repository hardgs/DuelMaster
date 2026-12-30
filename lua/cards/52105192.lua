-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52105192, "Hidden Armory", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Send the top card of your Deck to the GY;", operation = function(g) kit.op(g, { op = "mill", n = 1, who = "me" }) end }
end)
