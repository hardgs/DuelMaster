-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3381441, "Gravekeeper's Priestess", function(c)
  c:continuous{ stat = { atk = 200, def = 200 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any", names = { "gravekeeper's" } } } }) end, description = "All \"Gravekeeper's\" monsters on the field gain 200 ATK/DEF." }
end)
