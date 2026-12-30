-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41249545, "Grass Phantom", function(c)
  c:continuous{ stat = { atk = function(g, t) return 500 * kit.count_per(g, { text = "\"grass phantom\" in your graveyard" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "\"grass phantom\" in your graveyard" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 500 ATK for each \"Grass Phantom\" in your Graveyard." }
end)
