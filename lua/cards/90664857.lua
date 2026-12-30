-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90664857, "Virtual World Shell - Jaja", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 1 material from this card", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "indestructible_battle", dur = "end_turn", both = false }) end }
  c:ignition{ range = { "monster" }, description = "You can banish that opponent's monster.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
end)
