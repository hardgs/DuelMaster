-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10719350, "Fire Formation - Tensu", function(c)
  c:continuous{ stat = { atk = 100, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "monster", race = "Beast-Warrior" } } }) end, description = "(You can only gain this effect once per turn.) All Beast-Warrior monsters you control gain 100 ATK." }
end)
