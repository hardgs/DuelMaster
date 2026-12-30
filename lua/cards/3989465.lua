-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3989465, "Lavalval Ignis", function(c)
  c:trigger{ range = { "monster" }, description = "You can detach 1 Xyz Material from this card once per battle;", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared" }) end, event = "attack_declared", cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 500, def = 0, dur = "end_turn" }) end }
end)
