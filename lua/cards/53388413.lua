-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53388413, "Commander Gottoms, Swordmaster", function(c)
  c:continuous{ stat = { atk = 400, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any", faceUp = true, names = { "saber" } } } }) end, description = "All face-up \"Saber\" monsters you control gain 400 ATK." }
end)
