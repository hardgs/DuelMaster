-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(99531088, "Jurassic Power", function(c)
  c:continuous{ stat = { atk = 300, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "monster", race = "Dinosaur" } } }) end, description = "All Dinosaur monsters you control gain 300 ATK." }
  c:activate{ range = { "hand" }, description = "add 1 Dinosaur monster with 1200 DEF from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Dinosaur", exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
