-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5779502, "Underdog", function(c)
  c:quick{ range = { "monster" }, description = "negate the effects of all face-up monsters your opponent controls.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:quick{ range = { "monster" }, description = "negate the effects of all face-up monsters you control.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
