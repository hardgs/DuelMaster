-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34225426, "Tearlaments Perlegia", function(c)
  c:continuous{ stat = { atk = 500, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "monster", names = { "tearlaments" }, isFusion = true } } }) end, description = "Fusion Monsters and \"Tearlaments\" monsters you control gain 500 ATK." }
end)
