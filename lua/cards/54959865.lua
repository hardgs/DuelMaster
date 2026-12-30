-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54959865, "Neo-Spacian Air Hummingbird", function(c)
  c:ignition{ range = { "monster" }, description = "You can gain 500 LP for each card in your opponent's hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "heal", n = 500, who = "me" }) end }
end)
