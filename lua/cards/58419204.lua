-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58419204, "Survival Instinct", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "gain 400 Life Points for each Dinosaur-Type monster banished to activate this card.", operation = function(g) kit.op(g, { op = "heal", n = 400, who = "me" }) end }
end)
