-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63251695, "Dinomist Rex", function(c)
  c:trigger{ range = { "monster" }, description = "You can Tribute 1 other \"Dinomist\" monster", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared" }) end, event = "attack_declared", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", names = { "dinomist" } } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) end }
end)
