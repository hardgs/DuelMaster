-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69196160, "Thunder Crash", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Destroy all monsters you control", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "me", kind = "monster" }, n = { min = 1, max = 99, all = true } } }) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
end)
