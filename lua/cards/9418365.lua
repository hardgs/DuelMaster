-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9418365, "Bujin Hirume", function(c)
  c:trigger{ range = { "grave" }, description = "You can discard 1 card", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, event = { "destroyed", "battle_destroyed" }, cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "discardRandom", n = 1, who = "opponent" }) end }
end)
