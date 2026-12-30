-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64734921, "The Agent of Creation - Venus", function(c)
  c:ignition{ range = { "monster" }, description = "You can pay 500 LP;", cost = function(g) if kit.pay(g, { op = "payLp", n = 500 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "mystical shine ball" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
