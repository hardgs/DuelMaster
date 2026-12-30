-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58036229, "Protectcode Talker", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your GY, but banish it when it leaves the field.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", names = { "firewall" }, isLink = true }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
