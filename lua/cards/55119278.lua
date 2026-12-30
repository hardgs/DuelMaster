-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55119278, "Morphtronic Radion", function(c)
  c:continuous{ stat = { atk = 800, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any", names = { "morphtronic" } } } }) end, description = "\"Morphtronic\" monsters you control gain 800 ATK." }
end)
