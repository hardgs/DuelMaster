-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(47826112, "Poseidra, the Atlantean Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute 3 Level 3 or lower WATER monsters;", cost = function(g) if kit.pay(g, { op = "tribute", n = 3, filter = { where = "field", who = "both", kind = "monster", attribute = "WATER", levelMax = 3 } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
