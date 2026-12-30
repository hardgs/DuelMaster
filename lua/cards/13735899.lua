-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13735899, "Mysterion the Dragon Crown", function(c)
  c:ignition{ range = { "monster" }, description = "banish that monster", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 1, max = 99, all = true } } }) end }
end)
