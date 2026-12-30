-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10489311, "Hero Medal", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "draw 1 card.", condition = function(g) return kit.check_cond(g, { t = "event", event = "sent_to_grave", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
