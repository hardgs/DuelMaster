-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43419178, "Ashtraya Mikumari-no-Mikoto", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "Set it.", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "facedown" }) end }
end)
