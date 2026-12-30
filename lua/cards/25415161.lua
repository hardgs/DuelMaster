-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25415161, "Springans Interluder", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "Special Summon 1 Level 8 monster from your GY.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", level = 8 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
