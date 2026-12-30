-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(46148485, "Sphinx of the Cycle", function(c)
  c:ignition{ range = { "monster" }, description = "return it to the hand.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
