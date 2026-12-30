-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93238626, "Don Thousand's Throne", function(c)
  c:activate{ range = { "hand" }, description = "You can send this card to the Graveyard;", cost = function(g) if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)
