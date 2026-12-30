-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79861914, "Yosen Whirlwind", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "return it to the hand.", condition = function(g) return kit.check_cond(g, { t = "event", event = "returned_to_hand" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
  c:trigger{ description = "destroy this card.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "me" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
