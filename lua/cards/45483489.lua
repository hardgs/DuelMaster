-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45483489, "Deep Sea Sentry", function(c)
  c:ignition{ range = { "monster" }, description = "You can send the top 2 cards of your Deck to the GY", operation = function(g) kit.op(g, { op = "mill", n = 2, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "add it to your hand.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", attribute = "WATER", names = { "deep sea sentry" }, exclude = "deep sea sentry", levelMax = 4 } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
