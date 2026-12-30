-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52534264, "Second Expedition into Danger!", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Discard 1 card", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
  c:activate{ description = "it gains 500 ATK/DEF until the end of this turn.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "danger!" } } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 500, def = 500, dur = "end_turn" }) end }
  c:activate{ description = "draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
