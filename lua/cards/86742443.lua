-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(86742443, "Royal Writ of Taxation", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "inflict 1000 damage to your opponent.", operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)
