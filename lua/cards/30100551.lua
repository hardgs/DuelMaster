-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(30100551, "Minerva, the Exalted Lightsworn", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 1 material from this card;", cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "mill", n = 3, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "You can send the top 3 cards of your Deck to the GY", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "mill", n = 3, who = "me" }) end }
end)
