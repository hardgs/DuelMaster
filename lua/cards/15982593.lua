-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15982593, "Centur-Ion Legatia", function(c)
  c:ignition{ range = { "monster" }, description = "You can draw 1 card", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "you can destroy the monster your opponent controls with the highest ATK (your choice, if tied).", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
