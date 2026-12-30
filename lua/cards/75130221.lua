-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75130221, "Code Radiator", function(c)
  c:trigger{ range = { "grave" }, description = "also negate its effects.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "equipped") and kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, event = "sent_to_grave", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) end }
end)
