-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85360035, "Dual Avatar Fists - Yuhi", function(c)
  c:ignition{ range = { "monster" }, description = "destroy it", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "dual avatar" } } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "dual avatar" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "monster" }, description = "You can add this card to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
