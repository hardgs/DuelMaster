-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10282757, "Planckton", function(c)
  c:continuous{ props = { "cannot_attack" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster", level = 4, isXyz = true } } }) end, description = "Rank 4 or higher Xyz Monsters cannot attack." }
end)
