-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2362787, "Light of Redemption", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Pay 800 Life Points", cost = function(g) if kit.pay(g, { op = "payLp", n = 800 }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { where = "banished", who = "me", kind = "monster", attribute = "LIGHT" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
