-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37007105, "Cybersal Cyclone", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "banish 1 monster from your GY that has the same Link Rating as that monster", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster", isLink = true } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster" }, n = { min = 1, max = 1 } } }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
