-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52020510, "Dinomorphia Alert", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Pay half your LP;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "payLpHalf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "dinomorphia" }, exclude = "dinomorphia" }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)
