-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(81192859, "Gagaku-P.U.N.K. Wild Picking", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can destroy that opponent's monster.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
