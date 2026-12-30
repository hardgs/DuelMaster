-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74582050, "Dinomist Eruption", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy it.", condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
