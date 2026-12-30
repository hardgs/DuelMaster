-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55585856, "Ms. Tick Call", function(c)
  c:ignition{ range = { "hand" }, description = "You can discard 1 other Spellcaster monster or 1 Spell/Trap;", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "hand" }) end, cost = function(g) if kit.pay(g, { op = "discard", n = 1, filter = { where = "spelltrap", who = "both", kind = "spelltrap", race = "Spellcaster" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
