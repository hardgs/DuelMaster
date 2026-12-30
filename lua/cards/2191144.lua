-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2191144, "Night Papilloperative", function(c)
  c:continuous{ stat = { atk = function(g, t) return 300 * kit.count_per(g, { text = "xyz material attached to a monster on the field" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "xyz material attached to a monster on the field" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "this card gains 300 ATK for each Xyz Material attached to a monster on the field." }
end)
