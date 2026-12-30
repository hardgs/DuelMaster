-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82140600, "Avalon", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "banish those targets", target = function(g) return kit.target(g, { t = "target", n = { min = 5, max = 5 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "noble knight" } } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "field", filter = { where = "field", who = "both", kind = "any" }, n = { min = 1, max = 99, all = true } } }) end }
end)
