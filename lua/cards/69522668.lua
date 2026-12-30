-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69522668, "Magikey Fiend - Transfurlmine", function(c)
  c:ignition{ range = { "monster" }, description = "You can destroy that monster(s).", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
