-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19089195, "Sea Stealth Attack", function(c)
  c:ignition{ range = { "monster" }, description = "Destroy that opponent's monster.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
