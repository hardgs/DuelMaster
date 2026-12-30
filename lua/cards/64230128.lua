-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64230128, "Zaralaam the Dark Palace", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "your opponent cannot activate cards or effects during the Battle Phase.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", attribute = "LIGHT", names = { "dunnell, the noble arms of light" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "lock", who = "opponent", kind = "all", dur = "end_turn" }) end }
end)
