-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98266377, "Elemental HERO Heat", function(c)
  c:continuous{ stat = { atk = function(g, t) return 200 * kit.count_per(g, { text = "\"elemental hero\" monster you control" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "\"elemental hero\" monster you control" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 200 ATK for each \"Elemental HERO\" monster you control." }
end)
