-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37406863, "Fengsheng Mirror", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Look at your opponent's hand.", operation = function(g) kit.op(g, { op = "revealHand", who = "opponent" }) end }
end)
