-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(96746083, "True King Agnimazud, the Vanisher", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 non-FIRE Wyrm monster from your GY to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", race = "Wyrm", attribute = "FIRE", exclude = "gy" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
