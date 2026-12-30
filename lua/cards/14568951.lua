-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(14568951, "Blue Dragon Ninja", function(c)
  c:continuous{ props = { "cannot_attack" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster" } } }) end, description = "this turn, that monster's effects are negated, also that monster cannot attack." }
end)
