-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(39041729, "Spacetime Transcendence", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 Dinosaur monster from your hand or GY whose Level equals the total Levels of those banished monsters, but it cannot attack this turn.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Dinosaur" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
