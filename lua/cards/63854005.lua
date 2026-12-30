-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63854005, "Ready Fusion", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Pay 1000 LP;", cost = function(g) if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", levelMax = 6, isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
