-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11747708, "Spore", function(c)
  c:ignition{ range = { "grave" }, description = "Special Summon this card from your Graveyard and increase its Level by the Level of that banished monster.", condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
