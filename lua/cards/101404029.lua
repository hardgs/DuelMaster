-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(101404029, "Neo Blue-Eyes Hyper Ultimate Dragon", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can banish that monster.", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
end)
