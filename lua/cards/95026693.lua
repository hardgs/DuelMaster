-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(95026693, "Soul of Fire", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Your opponent draws 1 card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "opponent" }) end }
end)
