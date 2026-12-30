-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90036274, "Clear Wing Fast Dragon", function(c)
  c:ignition{ range = { "spell" }, description = "Special Summon this card from your Pendulum Zone.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can place this card in your Pendulum Zone.", operation = function(g) kit.op(g, { op = "pendulumSet", sel = { t = "self" } }) end }
end)
