-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64276752, "Arc Rebellion Xyz Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 1 material from this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
