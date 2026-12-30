-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(4931121, "Full Force Virus", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Tribute 1 DARK monster with 2000 or more DEF;", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", attribute = "DARK" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "revealHand", who = "opponent" }) end }
end)
