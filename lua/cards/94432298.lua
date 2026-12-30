-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94432298, "Void Launch", function(c)
  c:ignition{ range = { "monster" }, description = "send this card to the Graveyard.", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "standby", who = "both" }) and kit.check_cond(g, { t = "and", c = { { t = "phase", phase = "standby", who = "both" }, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", names = { "infernoid" } }, n = { min = 1, max = 1 } } } }) end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)
