-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(68597372, "Wind-Up Zenmaister", function(c)
  c:continuous{ stat = { atk = function(g, t) return 300 * kit.count_per(g, { text = "xyz material attached to this card" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "xyz material attached to this card" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 300 ATK for each Xyz Material attached to this card." }
end)
