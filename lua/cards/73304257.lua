-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73304257, "Alpha, the Master of Beasts", function(c)
  c:ignition{ range = { "monster" }, description = "return them to the hand, then", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 99 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", race = "Beast" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
