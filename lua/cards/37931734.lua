-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37931734, "Generaider Boss Fight", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "your opponent draws 1 card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "opponent" }) end }
end)
