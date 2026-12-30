-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8233522, "Ally of Justice Cycle Reader", function(c)
  c:quick{ range = { "monster" }, description = "banish those targets.", target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 2 }, where = "grave", who = "opponent", filter = { where = "grave", who = "opponent", kind = "monster", attribute = "LIGHT" } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
