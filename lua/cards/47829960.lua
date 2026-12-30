-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(47829960, "Chaosrider Gustaph", function(c)
  c:continuous{ stat = { atk = function(g, t) return 300 * kit.count_per(g, { text = "card removed, until the end of your opponent's next turn" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "card removed, until the end of your opponent's next turn" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 300 ATK for each card removed, until the end of your opponent's next turn." }
end)
