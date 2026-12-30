-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70083723, "Naturia Dragonfly", function(c)
  c:continuous{ props = { "indestructible_battle" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card cannot be destroyed by battle with a monster that has 2000 or more ATK." }
  c:continuous{ stat = { atk = function(g, t) return 200 * kit.count_per(g, { text = "\"naturia\" monster in your graveyard" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "\"naturia\" monster in your graveyard" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 200 ATK for each \"Naturia\" monster in your Graveyard." }
end)
