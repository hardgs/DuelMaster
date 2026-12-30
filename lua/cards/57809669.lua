-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(57809669, "Hecahands Tartaros", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "return it to the hand.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", names = { "hecahands" } }, n = { min = 1, max = 1 } }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { where = "spelltrap", who = "opponent", kind = "spelltrap" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
