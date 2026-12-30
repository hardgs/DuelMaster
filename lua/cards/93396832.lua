-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93396832, "Smashing Horn", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "Negate the activation and destroy it.", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "trap" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
