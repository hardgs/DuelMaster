-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(86239173, "Horned Saurus", function(c)
  c:continuous{ props = { "direct_attack" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card can attack directly the turn it is Special Summoned." }
end)
