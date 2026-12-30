-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59762399, "Performapal Odd-Eyes Light Phoenix", function(c)
  c:ignition{ range = { "spell" }, description = "You can destroy the card in your other Pendulum Zone, and if you do, Special Summon this card.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "You can Tribute this card", cost = function(g) if kit.pay(g, { op = "tributeSelf" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "performapal" } } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 1000, def = 0, dur = "end_turn" }) end }
end)
