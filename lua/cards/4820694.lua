-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(4820694, "Constellar Tempest", function(c)
  c:ignition{ range = { "monster" }, description = "and if you do, halve your opponent's LP.", limit = { count = 1, per = "duel", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "end", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "me" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 2, max = 2 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "constellar" }, isXyz = true } }) end, operation = function(g) kit.op(g, { op = "halveLp", who = "opponent" }) end }
end)
