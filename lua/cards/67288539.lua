-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67288539, "Borrelcode Dragon", function(c)
  c:continuous{ props = { "indestructible_effect" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card cannot be destroyed by card effects while a Link Monster points to it." }
  c:ignition{ range = { "monster" }, description = "You can destroy all monsters on the field.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 1, max = 99, all = true } } }) end }
end)
