-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36006208, "Fire Lake of the Burning Abyss", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy those targets.", target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 3 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
