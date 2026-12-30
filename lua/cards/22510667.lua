-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(22510667, "Gouki The Solid Ogre", function(c)
  c:continuous{ props = { "indestructible_battle", "indestructible_effect" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Cannot be destroyed by battle or card effects while it points to a \"Gouki\" monster." }
end)
