-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65305468, "Number F0: Utopic Future", function(c)
  c:continuous{ props = { "indestructible_battle" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Cannot be destroyed by battle, and neither player takes any battle damage from attacks involving this card." }
end)
