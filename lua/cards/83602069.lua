-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(83602069, "Comrade Swordsman of Landstar", function(c)
  c:continuous{ stat = { atk = 400, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "monster", race = "Warrior" } } }) end, description = "All Warrior-Type monsters you control gain 400 ATK." }
end)
