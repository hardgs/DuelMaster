-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69757518, "Number C5: Chaos Chimera Dragon", function(c)
  c:continuous{ stat = { atk = function(g, t) return 1000 * kit.count_per(g, { text = "xyz material attached to it" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "xyz material attached to it" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 1000 ATK for each Xyz Material attached to it." }
end)
