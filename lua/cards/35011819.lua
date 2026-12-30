-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(35011819, "By Order of the Emperor", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can negate the activation, then the player whose effect activation was negated draws 1 card.", condition = function(g) return kit.check_cond(g, { t = "event", event = "summoned" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
