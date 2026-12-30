-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82197831, "Rampaging Smashtank Rhynosaber", function(c)
  c:continuous{ stat = { atk = function(g, t) return 700 * kit.count_per(g, { text = "card discarded" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "card discarded" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "this card gains 700 ATK for each card discarded." }
end)
