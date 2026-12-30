-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(92595825, "Twilight Rose Black Knight", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Black Rose Dragon\" or 1 Level 4 or lower Plant monster from your GY, but negate its effects.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", race = "Plant", names = { "black rose dragon" }, levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
