-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24151924, "G Golem Invalid Dolmen", function(c)
  c:ignition{ range = { "monster" }, description = "You can discard 1 Cyberse monster;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "discard", n = 1, filter = { where = "field", who = "both", kind = "monster", race = "Cyberse" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "You can negate the effects of all face-up cards your opponent currently controls.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
