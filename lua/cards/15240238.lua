-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15240238, "Mist Bird Clausolas", function(c)
  c:ignition{ range = { "monster" }, description = "its ATK becomes 0, and if it does, its effects are negated.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "setStat", sel = { t = "target" }, key = "atk", value = 0 }) end }
end)
