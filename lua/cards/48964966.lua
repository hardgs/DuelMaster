-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48964966, "Athena", function(c)
  c:ignition{ range = { "monster" }, description = "Inflict 600 damage to your opponent.", operation = function(g) kit.op(g, { op = "damage", n = 600, who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "Special Summon that target.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Fairy", names = { "athena" }, exclude = "athena" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
