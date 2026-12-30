-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7166709, "Steel-Stringed Sacrifice", function(c)
  c:ignition{ range = { "hand" }, description = "Special Summon this card from your hand.", condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "hand" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", levelMin = 5, exclude = "gy" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
