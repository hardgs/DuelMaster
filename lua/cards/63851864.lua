-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63851864, "Break! Draw!", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Draw 1 card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
