-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(86132414, "Abyss of the Sacred Beasts", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "change it to face-down Defense Position.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "facedown" }) end }
end)
