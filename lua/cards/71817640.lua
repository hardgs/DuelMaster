-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71817640, "Dragonic Pendulum", function(c)
  c:continuous{ stat = { atk = 300, def = 300 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any", names = { "dracoslayer" } } } }) end, description = "All \"Dracoslayer\" monsters on the field gain 300 ATK/DEF." }
  c:activate{ range = { "hand" }, description = "destroy it.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
