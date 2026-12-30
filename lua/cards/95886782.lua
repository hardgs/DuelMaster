-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(95886782, "ZW - Sylphid Wing", function(c)
  c:ignition{ range = { "monster" }, description = "It gains 800 ATK.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "utopia" } } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 800, def = 0, dur = "permanent" }) end }
  c:ignition{ range = { "monster" }, description = "you can send this card to the GY instead of 1 of those materials.", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)
