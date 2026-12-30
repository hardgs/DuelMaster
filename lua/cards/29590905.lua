-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29590905, "Super Junior Confrontation", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "After that battle, end the Battle Phase.", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)
