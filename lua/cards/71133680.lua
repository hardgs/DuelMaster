-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71133680, "Mermail Abyssnerei", function(c)
  c:ignition{ range = { "monster" }, description = "You can draw 1 card", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
