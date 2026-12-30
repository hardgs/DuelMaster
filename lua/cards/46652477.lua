-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(46652477, "The Transmigration Prophecy", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "shuffle those targets into the Deck(s).", target = function(g) return kit.target(g, { t = "target", n = { min = 2, max = 2 }, where = "grave", who = "both", filter = { where = "grave", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)
