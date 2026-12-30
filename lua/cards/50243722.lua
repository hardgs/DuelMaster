-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(50243722, "Burst Rebirth", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Pay 2000 Life Points", cost = function(g) if kit.pay(g, { op = "payLp", n = 2000 }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
