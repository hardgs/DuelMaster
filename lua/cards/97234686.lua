-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(97234686, "Gladiator Lash", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Your opponent discards 1 card of their choice.", operation = function(g) kit.op(g, { op = "discardRandom", n = 1, who = "opponent" }) end }
end)
