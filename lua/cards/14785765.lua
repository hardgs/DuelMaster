-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(14785765, "Blackwing - Zephyros the Elite", function(c)
  c:ignition{ range = { "grave" }, description = "Special Summon this card", limit = { count = 1, per = "duel", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "damage", n = 400, who = "me" }) end }
end)
