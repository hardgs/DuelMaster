-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93369354, "Fishborg Blaster", function(c)
  c:ignition{ range = { "monster" }, description = "You can discard 1 card;", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", faceUp = true, attribute = "WATER", levelMax = 3 }, n = { min = 1, max = 1 } }) end, cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
