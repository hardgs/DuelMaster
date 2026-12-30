-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51962254, "Hunter Owl", function(c)
  c:continuous{ stat = { atk = function(g, t) return 500 * kit.count_per(g, { text = "face-up wind monster you control" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "face-up wind monster you control" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 500 ATK for each face-up WIND monster you control." }
end)
