-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53701457, "Number 28: Titanic Moth", function(c)
  c:trigger{ range = { "monster" }, description = "You can detach 1 Xyz Material from this card;", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "damage_dealt", reason = "battle", who = "opponent" }) end, event = "damage_dealt", cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
