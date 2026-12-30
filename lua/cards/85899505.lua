-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85899505, "Timaeus the United Magical Dragon", function(c)
  c:quick{ range = { "monster" }, description = "destroy it.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "both", filter = { where = "spelltrap", who = "both", kind = "spelltrap" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
