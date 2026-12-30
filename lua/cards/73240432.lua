-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73240432, "Edge Imp Cotton Eater", function(c)
  c:continuous{ stat = { atk = 300, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any" } } }) end, description = "All Fusion Monsters you control gain 300 ATK." }
  c:ignition{ range = { "spell" }, description = "You can draw 1 card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "You can inflict 200 damage to your opponent for each \"Frightfur\" monster in your GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 200, who = "opponent" }) end }
end)
