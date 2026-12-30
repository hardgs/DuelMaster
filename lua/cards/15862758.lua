-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15862758, "Number iC1000: Numerounius Numerounia", function(c)
  c:trigger{ range = { "monster" }, description = "You can detach 1 material from this card;", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared", who = "opponent" }) end, event = "attack_declared", cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)
