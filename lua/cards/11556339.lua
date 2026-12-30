-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11556339, "Ritual Beast Steeds", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Destroy monsters on the field up to the number of \"Ritual Beast\" monsters you currently control.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", names = { "ritual beast" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "me", kind = "monster", names = { "ritual beast" } }, n = { min = 1, max = 1 } } }) end }
end)
