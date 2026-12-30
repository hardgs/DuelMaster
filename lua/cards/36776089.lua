-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36776089, "Sky Cavalry Centaurea", function(c)
  c:continuous{ props = { "indestructible_battle" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card cannot be destroyed by battle while it has Xyz Material." }
end)
