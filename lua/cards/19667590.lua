-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19667590, "Gogogo Gigas", function(c)
  c:ignition{ range = { "grave" }, description = "You can Special Summon this card from your Graveyard in face-up Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "defense" }) end }
end)
