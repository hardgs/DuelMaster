-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(50147815, "Sacred Beasts Combined Assault", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Sacred Beast\" monster from your hand or GY in Defense Position, then if you control 2 or more \"Sacred Beast\" monsters whose original Levels are 10", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "defense", names = { "sacred beast" } }, n = { min = 2, max = 99, minOnly = true } }, pos = "attack" }) end }
  c:activate{ description = "you can negate the effects of 1 face-up card your opponent controls, and if you do, destroy it.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
