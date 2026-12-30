-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(26050548, "Extox Hydra", function(c)
  c:ignition{ range = { "monster" }, description = "You can draw 1 card for every 1000 damage you inflicted.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
