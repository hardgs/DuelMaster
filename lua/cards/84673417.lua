-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84673417, "Jain, Twilightsworn General", function(c)
  c:ignition{ range = { "monster" }, description = "Send the top 2 cards of your Deck to the GY.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "mill", n = 2, who = "me" }) end }
end)
