-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53623827, "Top Runner", function(c)
  c:continuous{ stat = { atk = 600, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any", faceUp = true } } }) end, description = "All face-up Synchro Monsters you control gain 600 ATK." }
end)
