-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27873305, "D/D/D Wave Oblivion King Caesar Ragnarok", function(c)
  c:ignition{ range = { "monster" }, description = "return it to the hand", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "any", attribute = "DARK", names = { "d/d" } } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
