-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5255013, "Zefra Path", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Destroy this card if a card(s) in your Pendulum Zone is destroyed.", condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
