-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43803845, "Duck Dummy", function(c)
  c:continuous{ props = { "indestructible_effect" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Cannot be destroyed by card effects." }
end)
