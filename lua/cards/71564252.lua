-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71564252, "Thunder King Rai-Oh", function(c)
  c:ignition{ range = { "monster" }, description = "You can send this face-up card to the GY;", cost = function(g) if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
