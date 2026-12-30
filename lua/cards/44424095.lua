-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44424095, "Morphtronic Accelerator", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Destroy 1 card on the field, and draw 1 card.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "field", filter = { where = "field", who = "both", kind = "any" }, n = { min = 1, max = 1 } } }) end }
end)
