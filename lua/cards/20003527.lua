-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20003527, "Cloudian - Nimbusman", function(c)
  c:continuous{ props = { "indestructible_battle" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card cannot be destroyed by battle." }
  c:continuous{ stat = { atk = function(g, t) return 500 * kit.count_per(g, { text = "fog counter on the field" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "fog counter on the field" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 500 ATK for each Fog Counter on the field." }
end)
