-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62886670, "Marincess Sea Star", function(c)
  c:ignition{ range = { "monster" }, description = "You can send this card from your hand to the GY", cost = function(g) if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "marincess" } } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 800, def = 0, dur = "end_turn" }) end }
end)
