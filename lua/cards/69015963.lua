-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69015963, "Cyber-Stein", function(c)
  c:ignition{ range = { "monster" }, description = "You can pay 5000 LP;", cost = function(g) if kit.pay(g, { op = "payLp", n = 5000 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", pos = "attack", isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
