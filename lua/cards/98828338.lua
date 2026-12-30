-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98828338, "Extinguishing the Ashened", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "you can add 1 Level 5 or higher Pyro monster from your GY to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", race = "Pyro", levelMin = 5, exclude = "gy" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
