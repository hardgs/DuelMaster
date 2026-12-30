-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59593925, "Resonant Destruction", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy that target.", condition = function(g) return kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
