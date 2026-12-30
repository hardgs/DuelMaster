-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(97682931, "Revolution Synchron", function(c)
  c:ignition{ range = { "monster" }, description = "You can send the top card of your Deck to the GY, and if you do, Special Summon this card, also its Level becomes 1.", limit = { count = 1, per = "duel", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "grave", who = "me", kind = "monster", levelMin = 7, isSynchro = true }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "mill", n = 1, who = "me" }) end }
end)
