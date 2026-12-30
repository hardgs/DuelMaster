-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(40418351, "Cyberdark Dragon", function(c)
  c:continuous{ stat = { atk = function(g, t) return 100 * kit.count_per(g, { text = "monster card in your graveyard" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "monster card in your graveyard" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 100 ATK for each Monster Card in your Graveyard." }
end)
