-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74078255, "Tearlaments Merrli", function(c)
  c:ignition{ range = { "monster" }, description = "You can send the top 3 cards of your Deck to the GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "mill", n = 3, who = "me" }) end }
end)
