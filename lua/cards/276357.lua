-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(276357, "Shinobird Salvation", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy it.", condition = function(g) return kit.check_cond(g, { t = "event", event = "returned_to_hand" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:trigger{ range = { "spell" }, description = "negate the attack, then end the Battle Phase.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared", who = "opponent" }) end, event = "attack_declared", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)
