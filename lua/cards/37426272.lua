-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37426272, "Materiactor Exareptor", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon this card in Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "defense" }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "You can discard this card", cost = function(g) if kit.pay(g, { op = "discardSelf" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", level = 3, isXyz = true } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 1500, def = 0, dur = "end_turn" }) end }
end)
