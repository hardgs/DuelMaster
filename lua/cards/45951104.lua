-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45951104, "Bot Herder", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Inflict 200 damage to your opponent.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", faceUp = false, pos = "defense" } }) end, operation = function(g) kit.op(g, { op = "damage", n = 200, who = "opponent" }) end }
end)
