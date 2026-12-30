-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54563536, "Machina Resavenger", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can send this card from your hand or field to the GY", cost = function(g) if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "machina" } } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 1200, def = 0, dur = "end_turn" }) end }
  c:ignition{ range = { "monster" }, description = "You can add this card to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
