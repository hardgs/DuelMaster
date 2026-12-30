-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24861088, "Chronomaly Nebra Disk", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Chronomaly\" card from your Deck to your hand, except \"Chronomaly Nebra Disk\".", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "chronomaly" }, exclude = "chronomaly nebra disk" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "grave" }, description = "You can Special Summon this card in Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "defense" }) end }
end)
