-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29157292, "Metal Illusionist", function(c)
  c:ignition{ range = { "monster" }, description = "you can draw 1 card.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
