-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54120521, "The Legend of Tickets", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "also draw 2 cards instead of 1 for your normal draw during your next Draw Phase.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)
