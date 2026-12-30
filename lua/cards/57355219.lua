-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(57355219, "Paradox Fusion", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "and if you do, destroy that card, also during your 2nd End Phase, return the banished Fusion Monster to your field in face-up Attack Position.", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
