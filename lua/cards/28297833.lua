-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28297833, "Necroface", function(c)
  c:continuous{ stat = { atk = function(g, t) return 100 * kit.count_per(g, { text = "card shuffled into the main deck by this effect" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "card shuffled into the main deck by this effect" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 100 ATK for each card shuffled into the Main Deck by this effect." }
end)
