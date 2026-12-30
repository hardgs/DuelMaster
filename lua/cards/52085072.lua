-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52085072, "Dystopia the Despondent", function(c)
  c:continuous{ props = { "cannot_attack" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "me", kind = "monster" } } }) end, description = "Other monsters you control cannot attack." }
end)
