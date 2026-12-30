-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2834264, "Beetrooper Armor Horn", function(c)
  c:ignition{ range = { "grave" }, description = "Special Summon this card, but banish it when it leaves the field.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "and", c = { { t = "phase", phase = "main1", who = "me" }, { t = "selfLocation", where = "grave" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
