-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56311997, "GMX - ALLOS", function(c)
  c:ignition{ range = { "monster" }, description = "gain 200 LP.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "heal", n = 200, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "Special Summon it.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Dinosaur", names = { "gmx" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "cannot_attack", dur = "permanent" }) end }
  c:ignition{ range = { "monster" }, description = "You can destroy that monster.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
