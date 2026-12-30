-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36668118, "Boot Sector Launch", function(c)
  c:continuous{ stat = { atk = 300, def = 300 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any", names = { "rokket" } } } }) end, description = "All \"Rokket\" monsters on the field gain 300 ATK/DEF." }
  c:activate{ range = { "hand" }, description = "Special Summon up to 2 \"Rokket\" monsters with different names from your hand in Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "defense", names = { "rokket" } }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)
