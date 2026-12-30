-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(46552140, "Adamancipator Laputite", function(c)
  c:continuous{ stat = { atk = 500, def = 500 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "monster", race = "Rock" } } }) end, description = "All Rock monsters you control gain 500 ATK/DEF." }
end)
