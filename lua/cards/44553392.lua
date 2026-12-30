-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44553392, "A Shattered, Colorless Realm", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy it, then, if the destroyed card's original name was \"Vicious Astraloud\"", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
