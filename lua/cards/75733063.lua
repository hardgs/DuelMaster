-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75733063, "Meklord Army of Skiel", function(c)
  c:continuous{ stat = { atk = function(g, t) return 200 * kit.count_per(g, { text = "\"meklord\" monster on the field, except this card" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "\"meklord\" monster on the field, except this card" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 200 ATK for each \"Meklord\" monster on the field, except this card." }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Meklord Army\" monster from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "meklord army" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
