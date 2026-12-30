-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2137678, "Meklord Army of Granel", function(c)
  c:continuous{ stat = { atk = function(g, t) return 100 * kit.count_per(g, { text = "\"meklord\" monster on the field, except this card" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "\"meklord\" monster on the field, except this card" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 100 ATK for each \"Meklord\" monster on the field, except this card." }
end)
