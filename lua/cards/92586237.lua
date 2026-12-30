-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(92586237, "Bujin Mahitotsu", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "bujin" }, exclude = "gy" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
