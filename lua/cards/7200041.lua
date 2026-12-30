-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7200041, "Metal Shooter", function(c)
  c:continuous{ stat = { atk = function(g, t) return 800 * kit.count_per(g, { text = "of these counters on it" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "of these counters on it" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 800 ATK for each of these counters on it." }
end)
