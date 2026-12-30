-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41525660, "Nazuki the Vaylantz Ninja", function(c)
  c:ignition{ range = { "spell" }, description = "You can Special Summon this card to your Main Monster Zone in its same column.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "Special Summon it to your Main Monster Zone in its same column.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "me", filter = { where = "spelltrap", who = "me", kind = "spelltrap", names = { "vaylantz" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
