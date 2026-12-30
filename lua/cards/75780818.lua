-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75780818, "Dyna Tank", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Dinosaur monster from your GY.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", race = "Dinosaur" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
