-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54178659, "The Weather Painter Rainbow", function(c)
  c:ignition{ range = { "monster" }, description = "negate the Summon", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "event" }, approx = true }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:ignition{ range = { "banished" }, description = "You can Special Summon this banished card.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "You can banish this card;", condition = function(g) return kit.check_cond(g, { t = "chain" }) end, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "any" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
