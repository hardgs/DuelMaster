-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(26046205, "Vengeful Shinobi", function(c)
  c:ignition{ range = { "monster" }, description = "Draw 1 card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
