-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62314831, "New World - Amritara", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "and if you do, draw 1 card.", condition = function(g) return kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) kit.op(g, { op = "toDeck", sel = { t = "self" }, pos = "shuffle" }) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", exclude = "gy" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
