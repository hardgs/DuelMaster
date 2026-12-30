-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43321985, "Ancient Fairy Life Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can draw 1 card, or if \"World of Spirits\" is on the field", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "LIGHT", names = { "eternal sunshine" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
