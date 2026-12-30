-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63378869, "Aiza the Dragoness of Deranged Devotion", function(c)
  c:ignition{ range = { "monster" }, description = "You can destroy that opponent's monster, and if you do, both players take damage equal to its original ATK", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
