-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58504745, "Brotherhood of the Fire Fist - Cardinal", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 2 materials from this card", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "detach", n = 2 }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 2, max = 2 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", faceUp = true, attribute = "FIRE", names = { "fire fist" } } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)
