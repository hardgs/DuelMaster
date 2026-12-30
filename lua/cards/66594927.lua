-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66594927, "Meklord Deflection", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "your opponent takes no battle damage from attacks involving that face-up monster until the end of this turn, also its ATK becomes (permanently) the combined original ATK of all \"Meklord\" monsters you currently control.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "meklord" } } }) end, operation = function(g) kit.op(g, { op = "noBattleDamage", who = "opponent" }) end }
end)
