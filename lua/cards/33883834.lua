-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33883834, "Shien's Squire", function(c)
  c:ignition{ range = { "monster" }, description = "You can send this card from your hand to the Graveyard;", cost = function(g) if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "indestructible_battle", dur = "end_turn", both = false }) end }
end)
