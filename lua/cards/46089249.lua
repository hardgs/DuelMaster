-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(46089249, "Koa'ki Ring", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Destroy that monster, and both players take 1000 damage.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
