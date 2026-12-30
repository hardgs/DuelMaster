-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(39733924, "Full-Armored Xyz", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can banish this card from your GY", condition = function(g) return kit.check_cond(g, { t = "event", event = "battle_destroyed" }) end, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", isXyz = true } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
