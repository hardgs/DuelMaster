-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74798297, "Shiranui Style Success", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 Zombie monster from your hand, but banish it when it leaves the field.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Zombie" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
