-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(81109178, "Fire Cracker", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can discard this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "discardSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
  c:trigger{ range = { "monster" }, description = "and if you do, inflict 300 damage to your opponent for each.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "me" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
end)
