-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59281922, "Cyber Dragon Drei", function(c)
  c:trigger{ range = { "banished" }, description = "it cannot be destroyed by battle or card effects this turn.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "banished" } }) end, event = "banished", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "any", names = { "cyber dragon" } } }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "indestructible_effect", dur = "end_turn", both = true }) end }
end)
