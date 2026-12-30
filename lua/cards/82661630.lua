-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82661630, "Ryu-Ge Realm - Dino Domains", function(c)
  c:continuous{ stat = { atk = 300, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any", names = { "ryu-ge" } } } }) end, description = "\"Ryu-Ge\" monsters you control gain 300 ATK." }
  c:activate{ range = { "hand" }, description = "negate the activation.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
