-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(78625592, "Spiritual Swords of Revealing Light", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can pay 1000 LP;", cost = function(g) if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)
