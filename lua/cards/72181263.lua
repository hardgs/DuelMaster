-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72181263, "D/D Orthros", function(c)
  c:ignition{ range = { "spell" }, description = "destroy them.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "me", filter = { where = "spelltrap", who = "me", kind = "spelltrap", attribute = "DARK", names = { "d/d" } } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
