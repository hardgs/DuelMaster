-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56198785, "Guard Ghost", function(c)
  c:trigger{ range = { "monster" }, description = "it cannot be destroyed by battle or card effects this turn.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, event = "special_summoned", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "indestructible_effect", dur = "end_turn", both = true }) end }
  c:ignition{ range = { "monster" }, description = "You can add this card to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
