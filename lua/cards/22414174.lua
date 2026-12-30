-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(22414174, "Synchro Creed", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Draw 1 card, then, if 3 or more Synchro Monsters are on the field", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
