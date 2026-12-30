-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(983995, "Rebound", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "Negate that effect", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) end }
  c:trigger{ range = { "spell" }, description = "Draw 1 card.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "sent_to_grave", who = "opponent" }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
