-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(21057444, "Marincess Springirl", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:trigger{ range = { "grave" }, description = "inflict 200 damage to your opponent for each \"Marincess\" card sent.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "damage", n = 200, who = "opponent" }) end }
end)
