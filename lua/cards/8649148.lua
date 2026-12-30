-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8649148, "Deep Sweeper", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute this card", cost = function(g) if kit.pay(g, { op = "tributeSelf" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "both", filter = { where = "spelltrap", who = "both", kind = "spelltrap" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
