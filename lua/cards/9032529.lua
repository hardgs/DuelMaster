-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9032529, "Graceful Tear", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "gain 2000 LP.", operation = function(g) kit.op(g, { op = "heal", n = 2000, who = "me" }) end }
end)
