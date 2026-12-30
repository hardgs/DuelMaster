-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80045583, "Ancient Gear Cannon", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute this card;", cost = function(g) if kit.pay(g, { op = "tributeSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
