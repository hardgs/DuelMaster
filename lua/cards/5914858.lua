-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5914858, "Junora the Power Patron of Tuning", function(c)
  c:ignition{ range = { "monster" }, description = "You can negate the effects of all face-up cards your opponent controls.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
