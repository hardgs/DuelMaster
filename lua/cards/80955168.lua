-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80955168, "Trap of the Imperial Tomb", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy them.", target = function(g) return kit.target(g, { t = "target", n = { min = 2, max = 2 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
