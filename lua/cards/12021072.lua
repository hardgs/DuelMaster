-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12021072, "Child's Play", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "gain 300 LP.", operation = function(g) kit.op(g, { op = "heal", n = 300, who = "me" }) end }
end)
