-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19204398, "Ally of Justice Light Gazer", function(c)
  c:continuous{ stat = { atk = function(g, t) return 200 * kit.count_per(g, { text = "light monster in your opponent's graveyard" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "light monster in your opponent's graveyard" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 200 ATK for each LIGHT monster in your opponent's Graveyard." }
end)
