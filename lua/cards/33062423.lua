-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33062423, "Decode Destruction", function(c)
  c:ignition{ range = { "monster" }, description = "That monster gains 500 ATK for each monster it currently points to.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 500, def = 0, dur = "permanent" }) end }
  c:ignition{ range = { "monster" }, description = "Destroy all cards your opponent controls.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "field", filter = { where = "field", who = "opponent", kind = "any" }, n = { min = 1, max = 99, all = true } } }) end }
end)
