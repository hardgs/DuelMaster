-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(21123811, "Cosmic Blazar Dragon", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "Negate the activation", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) kit.op(g, { op = "toGrave", sel = { t = "event" }, approx = true }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:trigger{ range = { "monster" }, description = "Negate the attack, then end the Battle Phase.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared", who = "opponent" }) end, mandatory = true, event = "attack_declared", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)
