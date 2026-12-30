-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(101403081, "Nahar-Dex, Driver of the Seven Swords", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your hand or GY, but banish it when it leaves the field.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "me", kind = "monster", isEffect = true }, n = { min = 7, max = 7 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
