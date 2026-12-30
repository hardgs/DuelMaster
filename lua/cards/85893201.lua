-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85893201, "Chain Ignition", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy that target.", condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed", who = "opponent" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
