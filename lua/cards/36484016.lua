-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36484016, "Miracle Synchro Fusion", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "draw 1 card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
