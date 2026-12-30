-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11411223, "Number 10: Illumiknight", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 1 Xyz Material from this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
