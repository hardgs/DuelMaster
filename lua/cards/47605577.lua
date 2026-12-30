-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(47605577, "Squeeze, the New Moon of Raise Moon", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can discard this card", cost = function(g) if kit.pay(g, { op = "discardSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
