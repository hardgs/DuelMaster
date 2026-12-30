-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75105429, "Synchro Ejection", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "your opponent draws 1 card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "opponent" }) end }
end)
