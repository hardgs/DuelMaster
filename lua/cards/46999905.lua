-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(46999905, "Saambell the Star Bonder", function(c)
  c:ignition{ range = { "spell" }, description = "You can destroy the card in your other Pendulum Zone, and if you do, Special Summon this card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 monster from your hand with the same Level as this card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
