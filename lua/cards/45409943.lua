-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45409943, "Luce the Dusk's Dark", function(c)
  c:ignition{ range = { "monster" }, description = "and if you do, destroy that card.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:trigger{ range = { "grave" }, description = "destroy it.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "destroyed" }) end, event = "destroyed", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
