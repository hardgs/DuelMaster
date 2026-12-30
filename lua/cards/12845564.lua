-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12845564, "Angelechy Endgame Problem", function(c)
  c:activate{ range = { "hand" }, description = "You can draw 1 card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "You can banish that monster(s).", operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Angelechy\" monster from your Extra Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "angelechy" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
