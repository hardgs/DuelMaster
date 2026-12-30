-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(99789342, "Dark Magic Curtain", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Pay half your LP;", cost = function(g) if kit.pay(g, { op = "payLpHalf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "DARK", names = { "dark magician" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
