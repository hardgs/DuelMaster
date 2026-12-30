-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17732278, "Neo-Spacian Glow Moss", function(c)
  c:trigger{ range = { "monster" }, description = "Your opponent draws 1 card and shows it, then, based on its type apply this effect.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared" }) end, mandatory = true, event = "attack_declared", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "opponent" }) kit.op(g, { op = "negateAttack" }) kit.op(g, { op = "changePos", sel = { t = "self" }, pos = "defense" }) end }
end)
