-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31458630, "Melodious Concerto", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
