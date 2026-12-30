-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(97168905, "Miracle Locus", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "your opponent draws 1 card, also that monster gains 1000 ATK until the end of this turn, and if it does, it can make up to 2 attacks on monsters during each Battle Phase this turn.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", faceUp = true, pos = "attack" } }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "opponent" }) end }
end)
