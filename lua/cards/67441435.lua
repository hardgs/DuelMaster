-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67441435, "Glow-Up Bulb", function(c)
  c:ignition{ range = { "grave" }, description = "You can send the top card of your Deck to the GY, and if you do, Special Summon this card.", limit = { count = 1, per = "duel", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "mill", n = 1, who = "me" }) end }
end)
