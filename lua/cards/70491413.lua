-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70491413, "Surprise Chain", function(c)
  c:ignition{ range = { "monster" }, description = "Send the top card of your Deck to the GY.", operation = function(g) kit.op(g, { op = "mill", n = 1, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "Draw 1 card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
