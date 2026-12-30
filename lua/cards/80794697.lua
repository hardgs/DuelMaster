-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80794697, "Flame Bufferlo", function(c)
  c:trigger{ range = { "grave" }, description = "You can discard 1 Cyberse monster", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "left_field" } }) end, event = "left_field", cost = function(g) if kit.pay(g, { op = "discard", n = 1, filter = { where = "field", who = "both", kind = "monster", race = "Cyberse" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)
