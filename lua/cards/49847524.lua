-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49847524, "Flame Administrator", function(c)
  c:continuous{ stat = { atk = 800, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any" } } }) end, description = "All Link Monsters you control gain 800 ATK." }
end)
