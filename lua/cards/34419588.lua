-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34419588, "Kuribeh", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can discard this card", cost = function(g) if kit.pay(g, { op = "discardSelf" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "kuriboh" } } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 1500, def = 0, dur = "permanent" }) end }
end)
