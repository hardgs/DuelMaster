-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(78564023, "Blackwing - Etesian of Two Swords", function(c)
  c:ignition{ range = { "monster" }, description = "You can send this card from your hand to the Graveyard;", cost = function(g) if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)
