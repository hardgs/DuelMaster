-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44595286, "Light of Judgment", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Discard 1 LIGHT monster to the GY;", cost = function(g) if kit.pay(g, { op = "discard", n = 1, filter = { where = "grave", who = "both", kind = "monster", attribute = "LIGHT" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "revealHand", who = "opponent" }) end }
end)
