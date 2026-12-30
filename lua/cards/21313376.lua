-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(21313376, "Number 14: Greedy Sarameya", function(c)
  c:trigger{ range = { "grave" }, description = "You can detach 1 Xyz Material from this card;", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "battle_destroyed" }) end, event = "battle_destroyed", cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "grave", filter = { where = "grave", who = "both", kind = "monster" }, n = { min = 1, max = 99, all = true } } }) end }
end)
