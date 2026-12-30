-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32086564, "Xyz Tribalrivals", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Destroy that opponent's monster.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
