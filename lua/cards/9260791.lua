-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9260791, "Galaxy-Eyes Cloudragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "tributeSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "galaxy-eyes" }, exclude = "galaxy-eyes cloudragon" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
