-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19059929, "Fire Formation - Gyokkou", function(c)
  c:continuous{ stat = { atk = 100, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "monster", race = "Beast-Warrior" } } }) end, description = "All Beast-Warrior-Type monsters you control gain 100 ATK." }
end)
