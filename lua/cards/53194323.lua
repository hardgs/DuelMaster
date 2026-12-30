-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53194323, "Dark Element", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Pay half your LP;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "payLpHalf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "gate guardian" }, levelMin = 11 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
