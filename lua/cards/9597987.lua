-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9597987, "Tenchi Kaimei", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy it.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:activate{ range = { "hand" }, description = "Special Summon them in face-down Defense Position.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 99 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "ninja" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
