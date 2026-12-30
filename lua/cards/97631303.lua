-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(97631303, "Magicians' Souls", function(c)
  c:ignition{ range = { "hand" }, description = "Special Summon this card.", condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "hand" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 \"Dark Magician\" or 1 \"Dark Magician Girl\" from your GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", attribute = "DARK", names = { "dark magician" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
