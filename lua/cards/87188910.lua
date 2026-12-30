-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(87188910, "Ravenous Crocodragon Archethys", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can discard 2 cards", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, cost = function(g) if kit.pay(g, { op = "discard", n = 2 }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
