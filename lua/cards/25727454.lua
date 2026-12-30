-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25727454, "Master Craftsman Gamil", function(c)
  c:ignition{ range = { "monster" }, description = "You can send this card from your hand to the GY;", cost = function(g) if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 300, def = 0, dur = "end_turn" }) end }
end)
