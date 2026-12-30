-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(42216237, "Angel of Zera", function(c)
  c:continuous{ stat = { atk = function(g, t) return 100 * kit.count_per(g, { text = "of your opponent's banished cards" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "of your opponent's banished cards" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 100 ATK for each of your opponent's banished cards." }
end)
