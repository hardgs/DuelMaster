-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90884403, "Phantasmal Lord Ultimitl Bishbaalkin", function(c)
  c:continuous{ props = { "indestructible_effect" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Cannot be destroyed by card effects." }
  c:continuous{ stat = { atk = function(g, t) return 1000 * kit.count_per(g, { text = "monster on the field" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "monster on the field" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 1000 ATK for each monster on the field." }
end)
