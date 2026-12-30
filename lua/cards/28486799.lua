-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28486799, "Backup Squad", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Draw 1 card for every 1000 damage you took.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
