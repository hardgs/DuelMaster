-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37803172, "Hazy Flame Peryton", function(c)
  c:continuous{ props = { "cannot_be_targeted" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Your opponent cannot target this card with card effects." }
  c:ignition{ range = { "monster" }, description = "Special Summon 2 \"Hazy Flame\" monsters from your Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "hazy flame" } }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)
