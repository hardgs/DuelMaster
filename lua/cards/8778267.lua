-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8778267, "Penetration Fusion", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can Tribute this card", cost = function(g) if kit.pay(g, { op = "tributeSelf" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 500, def = 0, dur = "permanent" }) end }
end)
