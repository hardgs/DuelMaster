-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71612253, "D/D/D Marksman King Tell", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 1 Xyz Material from this card", cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = -1000, def = 0, dur = "end_turn" }) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)
