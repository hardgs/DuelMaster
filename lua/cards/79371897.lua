-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79371897, "Reinforcement of the Army's Troops", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can Special Summon 1 Level 4 or lower Warrior monster from your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Warrior", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
