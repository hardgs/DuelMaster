-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62107612, "Dimension Wanderer", function(c)
  c:trigger{ range = { "banished" }, description = "You can send this card from your hand to the Graveyard;", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "banished" }) end, event = "banished", cost = function(g) if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "damage", n = 3000, who = "opponent" }) end }
end)
