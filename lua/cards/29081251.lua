-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29081251, "Hubrow, Founder of the Ominous Observers", function(c)
  c:ignition{ range = { "monster" }, description = "you can add 1 Level 6 or higher Zombie monster from your GY to your hand.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", race = "Zombie", levelMin = 6, exclude = "gy" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
