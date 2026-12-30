-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56100345, "Cyberdark Wurm", function(c)
  c:ignition{ range = { "hand" }, description = "Special Summon this card", condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "hand" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "you can add 1 \"Cyber\" Spell/Trap from your GY to your hand.", limit = { count = 1, per = "duel", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "cyber" }, exclude = "gy" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
