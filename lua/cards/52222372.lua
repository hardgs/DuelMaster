-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52222372, "Genex Turbine", function(c)
  c:continuous{ stat = { atk = 400, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any", faceUp = true, names = { "genex" } } } }) end, description = "All face-up \"Genex\" monsters you control gain 400 ATK." }
end)
