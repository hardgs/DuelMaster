-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66262416, "Destiny HERO - Dreamer", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card, and if you do, your monster cannot be destroyed by that battle, also you take no battle damage from that battle.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
