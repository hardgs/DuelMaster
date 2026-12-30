-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67225377, "Salamangreat Meer", function(c)
  c:trigger{ range = { "hand" }, description = "You can reveal this card;", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "added_to_hand", "returned_to_hand" } }) end, event = { "added_to_hand", "returned_to_hand" }, cost = function(g) if kit.pay(g, { op = "revealSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
  c:ignition{ range = { "hand" }, description = "Special Summon this card from your hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "hand" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
