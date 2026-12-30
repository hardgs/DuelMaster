-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(61654098, "World Legacy Discovery", function(c)
  c:continuous{ stat = { atk = 300, def = 300 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any", names = { "world chalice" } } } }) end, description = "All \"World Chalice\" monsters on the field gain 300 ATK/DEF." }
  c:activate{ range = { "hand" }, description = "Special Summon it in Defense Position.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "world chalice" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "defense" }) end }
end)
