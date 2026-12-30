-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55158350, "Fusion Draft", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Discard 1 card", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
