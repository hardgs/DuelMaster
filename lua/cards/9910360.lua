-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9910360, "D.3.S. Frog", function(c)
  c:continuous{ stat = { atk = function(g, t) return 500 * kit.count_per(g, { text = "\"treeborn frog\" in your graveyard" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "\"treeborn frog\" in your graveyard" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 500 ATK for each \"Treeborn Frog\" in your Graveyard." }
end)
