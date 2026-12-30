-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34004470, "The Big Saturn", function(c)
  c:ignition{ range = { "monster" }, description = "You can discard 1 card and pay 1000 Life Points;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 1000, def = 0, dur = "permanent" }) end }
end)
