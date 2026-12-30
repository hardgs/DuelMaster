-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84055227, "Maiden of Macabre", function(c)
  c:continuous{ stat = { atk = function(g, t) return 200 * kit.count_per(g, { text = "spell counter on it" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "spell counter on it" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 200 ATK for each Spell Counter on it." }
end)
