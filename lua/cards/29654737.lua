-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29654737, "Amazoness Chain Master", function(c)
  c:trigger{ range = { "grave" }, description = "You can pay 1500 LP;", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" }, reason = "battle" }) end, event = "battle_destroyed", cost = function(g) if kit.pay(g, { op = "payLp", n = 1500 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "revealHand", who = "opponent" }) end }
end)
