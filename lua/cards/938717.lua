-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(938717, "Boot-Up Corporal - Command Dynamo", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your hand", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 2 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Machine", names = { "gadget" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
