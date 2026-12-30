-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3105404, "Brilliant Spark", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "add this card to your hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "event", event = "destroyed", who = "opponent" }, { t = "selfLocation", where = "grave" } } }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
