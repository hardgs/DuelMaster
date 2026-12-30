-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6855503, "Masquerade the Blazing Dragon", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card, but banish it when it leaves the field.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "control", who = "me", filter = { where = "field", who = "both", kind = "any" }, n = { min = 1, max = 1 } }, { t = "control", who = "opponent", filter = { where = "grave", who = "me", kind = "monster", isLink = true }, n = { min = 1, max = 1 } } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
