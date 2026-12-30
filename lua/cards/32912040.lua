-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32912040, "Triamid Master", function(c)
  c:ignition{ range = { "monster" }, description = "destroy it.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:quick{ range = { "monster" }, description = "send it to the Graveyard", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "me", filter = { where = "spelltrap", who = "me", kind = "spell", names = { "triamid" } } }) end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)
