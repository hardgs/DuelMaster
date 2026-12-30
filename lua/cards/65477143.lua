-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65477143, "Abyss Actor - Liberty Dramatist", function(c)
  c:trigger{ range = { "spell" }, description = "You can discard 1 card;", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared" }) end, event = "attack_declared", cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
