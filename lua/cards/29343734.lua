-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29343734, "Elemental HERO Electrum", function(c)
  c:continuous{ stat = { atk = function(g, t) return 300 * kit.count_per(g, { text = "monster your opponent controls that shares an attribute with this card" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "monster your opponent controls that shares an attribute with this card" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 300 ATK for each monster your opponent controls that shares an Attribute with this card." }
end)
