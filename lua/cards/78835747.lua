-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(78835747, "Performapal Kaleidoscorp", function(c)
  c:continuous{ stat = { atk = 300, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any", attribute = "LIGHT" } } }) end, description = "All LIGHT monsters you control gain 300 ATK." }
end)
