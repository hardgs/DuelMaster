-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91237821, "Clown Crew Fiends", function(c)
  c:continuous{ stat = { atk = 1000, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any" } } }) end, description = "Tribute Summoned monsters you control gain 1000 ATK." }
end)
