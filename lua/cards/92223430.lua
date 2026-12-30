-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(92223430, "Elborz, the Sacred Lands of Simorgh", function(c)
  c:continuous{ stat = { atk = 300, def = 300 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "monster", race = "Beast", attribute = "WIND" } } }) end, description = "All WIND Winged Beast monsters on the field gain 300 ATK/DEF." }
end)
