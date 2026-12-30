-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(60316373, "Heraldic Beast Aberconway", function(c)
  c:ignition{ range = { "grave" }, description = "add that target to your hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
