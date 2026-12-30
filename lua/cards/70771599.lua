-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70771599, "Supreme King Dragon Clear Wing", function(c)
  c:ignition{ range = { "monster" }, description = "You can destroy all face-up monsters your opponent controls.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } }) end }
  c:ignition{ range = { "monster" }, description = "You can destroy that monster", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:ignition{ range = { "grave" }, description = "You can Tribute 2 \"Supreme King Dragon\" monsters;", condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, cost = function(g) if kit.pay(g, { op = "tribute", n = 2, filter = { where = "field", who = "both", kind = "monster", names = { "supreme king dragon" } } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
