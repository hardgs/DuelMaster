-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(61272280, "Vahram, the Magistus Divinity Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can destroy that opponent's monster.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
