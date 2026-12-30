-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66752837, "Keeper of the Shrine", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card, then, if that monster sent to the GY is a Normal Monster", condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "hand" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "you can add 1 Dragon Normal Monster from your GY to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", race = "Dragon", isNormal = true, exclude = "gy" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
