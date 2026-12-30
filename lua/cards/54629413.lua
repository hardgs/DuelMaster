-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54629413, "Guerilla Kite", function(c)
  c:trigger{ range = { "grave" }, description = "Inflict 500 damage to your opponent.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
