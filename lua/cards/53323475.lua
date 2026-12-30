-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53323475, "Puppet Shark", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Add it to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "facedown" }) end }
end)
