-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(97940434, "Chaos Hunter", function(c)
  c:trigger{ range = { "monster" }, description = "You can discard 1 card;", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "special_summoned", who = "opponent" }) end, event = "special_summoned", cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
