-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67831115, "World Legacy in Shadow", function(c)
  c:continuous{ stat = { atk = 300, def = 300 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any", names = { "krawler" } } } }) end, description = "All \"Krawler\" monsters on the field gain 300 ATK/DEF." }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 2 or lower Insect monster from your hand in face-up or face-down Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", faceUp = false, pos = "defense", race = "Insect", levelMax = 2 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
