-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32542011, "High Tide on Fire Island", function(c)
  c:ignition{ range = { "monster" }, description = "destroy 1 monster you control.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "me", kind = "monster" }, n = { min = 1, max = 1 } } }) end }
  c:ignition{ range = { "monster" }, description = "Destroy 1 monster on the field, then if you have any cards in your hand", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster" }, n = { min = 1, max = 1 } } }) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
