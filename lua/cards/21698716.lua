-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(21698716, "Crystal Beast Cobalt Eagle", function(c)
  c:ignition{ range = { "monster" }, description = "return that target to the top of the Deck.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "any", faceUp = true, names = { "crystal beast" } } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "top" }) end }
end)
