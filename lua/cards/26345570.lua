-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(26345570, "Chronomaly Pyramid Eye Tablet", function(c)
  c:continuous{ stat = { atk = 800, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any", names = { "chronomaly" } } } }) end, description = "All \"Chronomaly\" monsters you control gain 800 ATK." }
end)
