-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58787301, "Darklord Descent", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Pay half your LP;", cost = function(g) if kit.pay(g, { op = "payLpHalf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", faceUp = true, pos = "defense", names = { "darklord" } }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)
