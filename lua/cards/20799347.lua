-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20799347, "Virtual World Oto-Hime - Toutou", function(c)
  c:ignition{ range = { "grave" }, description = "Special Summon this card as a Tuner, but banish it when it leaves the field, also for the rest of this turn", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "control", who = "me", filter = { where = "field", who = "me", kind = "monster", race = "Psychic" }, n = { min = 0, max = 0 } }, { t = "selfLocation", where = "grave" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
