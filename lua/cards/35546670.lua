-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(35546670, "World Legacy Scars", function(c)
  c:continuous{ stat = { atk = 300, def = 300 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any", names = { "mekk-knight" } } } }) end, description = "All \"Mekk-Knight\" monsters on the field gain 300 ATK/DEF." }
  c:ignition{ range = { "monster" }, description = "draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
