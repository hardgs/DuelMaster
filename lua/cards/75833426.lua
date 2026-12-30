-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75833426, "Madolche Tea Break", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "Negate the activation", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
