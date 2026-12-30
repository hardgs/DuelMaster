-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16898077, "Flying Fortress SKY FIRE", function(c)
  c:ignition{ range = { "monster" }, description = "you can send 1 card from your hand to the Graveyard to destroy 1 card your opponent controls.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) kit.op(g, { op = "destroy", sel = { t = "target" } }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
