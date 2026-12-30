-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23603403, "Raidraptor - Satellite Cannon Falcon", function(c)
  c:continuous{ range = { "monster", "spell", "field" }, props = { "lock_all" }, description = "Your opponent cannot activate cards or effects in response to this effect's activation." }
  c:ignition{ range = { "monster" }, description = "You can detach 1 material from this card", cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = -800, def = 0, dur = "end_turn" }) end }
end)
